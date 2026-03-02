#!/bin/bash
# Jour 7 — Solution complète et commentée de backup.sh
# N'ouvre ce fichier qu'après avoir essayé backup.sh toi-même !

set -euo pipefail

# ─────────────────────────────────────────────
# Configuration par défaut
# ─────────────────────────────────────────────
SOURCE=""
DEST=""
KEEP=5
LOG_FILE=""
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
DERNIERE_SAUVEGARDE=""
NOM_BASE=""

# ─────────────────────────────────────────────
# Fonctions utilitaires
# ─────────────────────────────────────────────

log() {
    local message="$1"
    # date '+%Y-%m-%d %H:%M:%S' formate la date lisiblement
    local horodatage
    horodatage=$(date '+%Y-%m-%d %H:%M:%S')
    local ligne="[$horodatage] $message"

    # Afficher à l'écran
    echo "$ligne"

    # Écrire dans le fichier de log seulement si LOG_FILE est défini et non vide
    # -n teste si la chaîne est non vide
    if [[ -n "$LOG_FILE" ]]; then
        echo "$ligne" >> "$LOG_FILE"
    fi
}

erreur() {
    # Appelle log avec le préfixe [ERREUR] puis termine le script
    log "[ERREUR] $1"
    exit 1
}

usage() {
    echo "Usage : $0 --source <dossier> --dest <dossier> [--keep <N>]"
    echo ""
    echo "Options :"
    echo "  --source <chemin>   Dossier à sauvegarder (obligatoire)"
    echo "  --dest   <chemin>   Dossier de destination (obligatoire)"
    echo "  --keep   <N>        Nombre de sauvegardes à garder (défaut : 5)"
    echo ""
    echo "Exemple :"
    echo "  $0 --source ~/projets --dest ~/sauvegardes --keep 3"
}

# ─────────────────────────────────────────────
# Fonctions métier
# ─────────────────────────────────────────────

valider_args() {
    # -z teste si la chaîne est vide
    [[ -z "$SOURCE" ]] && erreur "Source non spécifiée. Utilise --source."
    [[ -d "$SOURCE" ]] || erreur "Source introuvable : $SOURCE"

    [[ -z "$DEST" ]] && erreur "Destination non spécifiée. Utilise --dest."

    # Créer la destination si elle n'existe pas encore
    if [[ ! -d "$DEST" ]]; then
        mkdir -p "$DEST" || erreur "Impossible de créer la destination : $DEST"
    fi

    [[ -w "$DEST" ]] || erreur "Destination non accessible en écriture : $DEST"

    # =~ vérifie que KEEP est un entier positif (regex)
    [[ "$KEEP" =~ ^[1-9][0-9]*$ ]] || erreur "--keep doit être un entier > 0 (reçu : $KEEP)"
}

creer_sauvegarde() {
    # basename extrait le dernier composant d'un chemin
    NOM_BASE=$(basename "$SOURCE")
    CHEMIN_SAUVEGARDE="$DEST/${NOM_BASE}_${TIMESTAMP}"

    # find -type f compte uniquement les fichiers (pas les dossiers)
    local nb_fichiers
    nb_fichiers=$(find "$SOURCE" -type f | wc -l)

    log "Démarrage de la sauvegarde de $SOURCE ($nb_fichiers fichiers)"
    log "Destination : $CHEMIN_SAUVEGARDE"

    # cp -r copie récursivement ; on capture l'erreur avec || erreur()
    if ! cp -r "$SOURCE" "$CHEMIN_SAUVEGARDE"; then
        erreur "Échec de la copie vers $CHEMIN_SAUVEGARDE"
    fi

    log "Sauvegarde créée : $CHEMIN_SAUVEGARDE ($nb_fichiers fichiers copiés)"
    DERNIERE_SAUVEGARDE="$CHEMIN_SAUVEGARDE"
}

nettoyer_ancien() {
    # Compter les dossiers de sauvegarde correspondant au motif
    # ls -d liste seulement les répertoires
    local sauvegardes
    sauvegardes=$(ls -dt "$DEST/${NOM_BASE}_"????????_?????? 2>/dev/null || true)
    local nb_sauvegardes
    nb_sauvegardes=$(echo "$sauvegardes" | grep -c . || true)

    if [[ $nb_sauvegardes -gt $KEEP ]]; then
        local nb_a_supprimer=$(( nb_sauvegardes - KEEP ))

        # ls -dt trie du plus récent au plus ancien
        # tail -n +$((KEEP+1)) garde tout à partir de la ligne KEEP+1 (les plus anciens)
        # xargs rm -rf les supprime
        echo "$sauvegardes" | tail -n "$nb_a_supprimer" | xargs rm -rf

        log "Nettoyage : $nb_a_supprimer ancienne(s) sauvegarde(s) supprimée(s)"
    else
        log "Nettoyage : rien à faire ($nb_sauvegardes/$KEEP sauvegardes)"
    fi
}

# ─────────────────────────────────────────────
# Parseur d'arguments
# ─────────────────────────────────────────────

# $# = nombre d'arguments restants
# shift 2 : consomme l'option et sa valeur (ex: --source /chemin)
while [[ $# -gt 0 ]]; do
    case "$1" in
        --source)
            SOURCE="$2"
            shift 2
            ;;
        --dest)
            DEST="$2"
            shift 2
            ;;
        --keep)
            KEEP="$2"
            shift 2
            ;;
        --aide|-h|--help)
            usage
            exit 0
            ;;
        *)
            echo "Option inconnue : $1"
            usage
            exit 1
            ;;
    esac
done

# ─────────────────────────────────────────────
# Main
# ─────────────────────────────────────────────

# Valider les arguments avant d'initialiser le log (DEST doit exister)
valider_args

# Maintenant que DEST est valide et existe, on peut définir le chemin du log
LOG_FILE="$DEST/backup_${TIMESTAMP}.log"

log "=== Sauvegarde démarrée le $(date '+%Y-%m-%d %H:%M:%S') ==="
log "Source      : $SOURCE"
log "Destination : $DEST"
log "Conservation: $KEEP sauvegarde(s)"

creer_sauvegarde
nettoyer_ancien

log "=== Sauvegarde terminée avec succès ==="
echo ""
echo "Résumé :"
echo "  Source    : $SOURCE"
echo "  Archive   : $DERNIERE_SAUVEGARDE"
echo "  Log       : $LOG_FILE"
