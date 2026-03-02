#!/bin/bash
# Jour 7 — Projet : Sauvegardeur automatisé
#
# Usage : ./backup.sh --source <dossier> --dest <dossier> [--keep <N>]
#
# Complète les sections marquées TODO.
# Lance les tests avec : bash tester_backup.sh

set -euo pipefail   # Arrêt sur erreur, variable non définie = erreur, pipefail

# ─────────────────────────────────────────────
# Configuration par défaut
# ─────────────────────────────────────────────
SOURCE=""
DEST=""
KEEP=5                      # nombre de sauvegardes à conserver
LOG_FILE=""                 # sera initialisé après avoir reçu DEST
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')

# ─────────────────────────────────────────────
# Fonctions utilitaires
# ─────────────────────────────────────────────

# TODO: Implémente la fonction 'log' qui :
#       - Prend un message en argument ($1)
#       - Préfixe le message avec la date/heure : "[2024-01-15 10:30:00] message"
#       - Affiche le message à l'écran (echo)
#       - L'écrit aussi dans $LOG_FILE (si LOG_FILE est défini et non vide)
#       Indice : date '+%Y-%m-%d %H:%M:%S'
log() {
    local message="$1"
    # TODO: construis la ligne horodatée


    # TODO: affiche et écrit dans le fichier de log si LOG_FILE est défini


}

# TODO: Implémente la fonction 'erreur' qui :
#       - Appelle log() avec le préfixe "[ERREUR] " + le message
#       - Termine le script avec exit 1
erreur() {
    # TODO


}

# Affiche l'aide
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

# TODO: Implémente 'valider_args' qui vérifie :
#       1. SOURCE est non vide (sinon erreur "Source non spécifiée")
#       2. SOURCE est un répertoire qui existe (sinon erreur "Source introuvable : $SOURCE")
#       3. DEST est non vide (sinon erreur "Destination non spécifiée")
#       4. Si DEST n'existe pas, le créer avec mkdir -p
#       5. DEST est accessible en écriture (sinon erreur "Destination non accessible en écriture : $DEST")
#       6. KEEP est un entier positif (sinon erreur "--keep doit être un entier > 0")
valider_args() {
    # TODO


}

# TODO: Implémente 'creer_sauvegarde' qui :
#       1. Construit le chemin complet de la sauvegarde :
#          NOM_BASE = nom du dossier source (basename "$SOURCE")
#          CHEMIN_SAUVEGARDE = "$DEST/${NOM_BASE}_${TIMESTAMP}"
#       2. Compte le nombre de fichiers dans SOURCE (find ... -type f | wc -l)
#       3. Logge "Démarrage de la sauvegarde de $SOURCE ($nb_fichiers fichiers)"
#       4. Copie SOURCE vers CHEMIN_SAUVEGARDE avec cp -r
#       5. En cas d'échec de la copie, appelle erreur()
#       6. Logge "Sauvegarde créée : $CHEMIN_SAUVEGARDE"
#       7. Stocke CHEMIN_SAUVEGARDE dans une variable globale DERNIERE_SAUVEGARDE
creer_sauvegarde() {
    # TODO


}

# TODO: Implémente 'nettoyer_ancien' qui :
#       1. Liste les dossiers de sauvegarde dans DEST correspondant au motif
#          "${NOM_BASE}_????????_??????" (8 chiffres + _ + 6 chiffres)
#       2. Compte le nombre de sauvegardes trouvées
#       3. Si le nombre dépasse KEEP :
#          - Calcule le nombre à supprimer : nb_a_supprimer = total - KEEP
#          - Trie du plus ancien au plus récent (ls -dt ... | tail)
#          - Supprime les plus anciens avec rm -rf
#          - Logge "Nettoyage : $nb_a_supprimer ancienne(s) sauvegarde(s) supprimée(s)"
#       4. Sinon logge "Nettoyage : rien à faire ($nb_sauvegardes/$KEEP sauvegardes)"
NOM_BASE=""    # sera défini dans creer_sauvegarde
nettoyer_ancien() {
    # TODO


}

# ─────────────────────────────────────────────
# Analyse des arguments ($@)
# ─────────────────────────────────────────────

# TODO: Implémente le parseur d'arguments.
#       Parcoure tous les arguments avec while [[ $# -gt 0 ]].
#       Gère : --source, --dest, --keep, --aide/-h (appelle usage; exit 0)
#       Pour toute option inconnue : affiche un message d'erreur et appelle usage; exit 1
#       Indice : utilise 'shift 2' après chaque option avec valeur,
#                'shift' après --aide/-h


# ─────────────────────────────────────────────
# Main — orchestration
# ─────────────────────────────────────────────

# Initialiser le fichier de log maintenant qu'on a DEST (si fourni)
# (sera réinitialisé correctement après valider_args qui peut créer DEST)

# TODO: Appelle valider_args


# Initialiser le fichier de log dans DEST
LOG_FILE="$DEST/backup_${TIMESTAMP}.log"

# TODO: Logge "=== Sauvegarde démarrée le $(date '+%Y-%m-%d %H:%M:%S') ==="


# TODO: Appelle creer_sauvegarde


# TODO: Appelle nettoyer_ancien


# TODO: Logge "=== Sauvegarde terminée avec succès ==="
#       et affiche un résumé :
#       "Source    : $SOURCE"
#       "Archive   : $DERNIERE_SAUVEGARDE"
#       "Log       : $LOG_FILE"

