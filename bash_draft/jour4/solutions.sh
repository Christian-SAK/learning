#!/bin/bash
# Jour 4 — Solutions commentées

# ─────────────────────────────────────────────
# Exercice 1 — Tests sur les chaînes
# ─────────────────────────────────────────────
saluer() {
    local prenom="$1"
    local resultat=""

    # -z teste si la chaîne est vide (longueur zéro)
    if [[ -z $prenom ]]; then
        resultat="Prénom manquant"
    # == compare deux chaînes (attention : utiliser [[ ]] et non [ ])
    elif [[ $prenom == "Alice" ]]; then
        resultat="Bonjour Alice, accès admin !"
    else
        resultat="Bonjour $prenom !"
    fi

    echo "$resultat"
}

echo "Exercice 1 :"
saluer "Alice"
saluer ""
saluer "Bob"

# ─────────────────────────────────────────────
# Exercice 2 — Tests numériques
# ─────────────────────────────────────────────
mention() {
    local note="$1"

    # Les opérateurs numériques : -ge (>=), -gt (>), -lt (<), etc.
    # On part du plus élevé vers le plus bas pour que les elif s'enchaînent correctement.
    if [[ $note -ge 16 ]]; then
        echo "Très bien"
    elif [[ $note -ge 14 ]]; then
        echo "Bien"
    elif [[ $note -ge 12 ]]; then
        echo "Assez bien"
    elif [[ $note -ge 10 ]]; then
        echo "Passable"
    else
        echo "Insuffisant"
    fi
}

echo "Exercice 2 :"
mention 20
mention 14
mention 5

# ─────────────────────────────────────────────
# Exercice 3 — Tests sur les fichiers
# ─────────────────────────────────────────────
verifier_chemin() {
    local chemin="$1"

    # -d : est un répertoire
    # -f : est un fichier régulier
    # -r : est lisible
    # L'ordre importe : tester -d avant -f (un dossier n'est pas un fichier)
    if [[ -d $chemin ]]; then
        echo "dossier"
    elif [[ -f $chemin && -r $chemin ]]; then
        echo "fichier lisible"
    else
        echo "n'existe pas"
    fi
}

echo "Exercice 3 :"
WORKDIR="/tmp/bash_j4_sol_$$"
mkdir -p "$WORKDIR/mondossier"
echo "contenu" > "$WORKDIR/existant.txt"
verifier_chemin "$WORKDIR/existant.txt"
verifier_chemin "$WORKDIR/mondossier"
verifier_chemin "$WORKDIR/fantome.txt"

# ─────────────────────────────────────────────
# Exercice 4 — Opérateurs logiques
# ─────────────────────────────────────────────
acces_autorise() {
    local age="$1"
    local abonnement="$2"

    # && dans [[ ]] : les deux conditions doivent être vraies
    if [[ $age -ge 18 && $abonnement == "premium" ]]; then
        echo "autorisé"
    else
        echo "refusé"
    fi
}

echo "Exercice 4 :"
acces_autorise 18 premium
acces_autorise 17 premium
acces_autorise 25 gratuit

# ─────────────────────────────────────────────
# Exercice 5 — case
# ─────────────────────────────────────────────
jour_semaine() {
    local numero="$1"

    # case est idéal quand on compare une variable à plusieurs valeurs fixes.
    # ;; termine chaque branche (équivalent du break en C).
    # *) est le cas par défaut (comme else).
    case $numero in
        1) echo "Lundi"    ;;
        2) echo "Mardi"    ;;
        3) echo "Mercredi" ;;
        4) echo "Jeudi"    ;;
        5) echo "Vendredi" ;;
        6) echo "Samedi"   ;;
        7) echo "Dimanche" ;;
        *) echo "Numéro invalide" ;;
    esac
}

echo "Exercice 5 :"
jour_semaine 1
jour_semaine 5
jour_semaine 9

# ─────────────────────────────────────────────
# Exercice 6 — Vérificateur d'environnement
# ─────────────────────────────────────────────
echo ""
echo "=== Vérification de l'environnement ==="

# -n teste si la chaîne est non-vide
if [[ -n $HOME ]]; then
    echo "[OK]      Variable HOME définie : $HOME"
else
    echo "[MANQUANT] Variable HOME non définie"
fi

# -f teste l'existence d'un fichier régulier
if [[ -f /etc/hostname ]]; then
    echo "[OK]      /etc/hostname existe"
else
    echo "[MANQUANT] /etc/hostname introuvable"
fi

# -w teste si le chemin est accessible en écriture
if [[ -w /tmp ]]; then
    echo "[OK]      /tmp est accessible en écriture"
else
    echo "[MANQUANT] /tmp n'est pas accessible en écriture"
fi

# 'command -v' retourne le chemin de la commande, ou rien si introuvable.
# On redirige vers /dev/null pour ne pas afficher le chemin.
if command -v git &>/dev/null; then
    echo "[OK]      git est disponible : $(command -v git)"
else
    echo "[MANQUANT] git n'est pas installé"
fi

rm -rf "$WORKDIR"
