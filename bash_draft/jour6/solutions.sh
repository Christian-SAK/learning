#!/bin/bash
# Jour 6 — Solutions commentées

# ─────────────────────────────────────────────
# Exercice 1 — maximum
# ─────────────────────────────────────────────
maximum() {
    local a="$1"
    local b="$2"
    # Les arguments sont passés par position : $1, $2 dans la fonction
    if [[ $a -ge $b ]]; then
        echo "$a"
    else
        echo "$b"
    fi
}

echo "Exercice 1 :"
maximum 3 7
maximum 10 2
maximum 5 5

# ─────────────────────────────────────────────
# Exercice 2 — Variables locales
# ─────────────────────────────────────────────
resultat_global="original"

modifier_local() {
    # 'local' crée une copie locale de la variable.
    # La variable globale du même nom reste intacte.
    local resultat_global="modifié"
    echo "Valeur locale : $resultat_global"
}

echo "Exercice 2 :"
modifier_local
echo "Valeur globale : $resultat_global"    # toujours "original"

# ─────────────────────────────────────────────
# Exercice 3 — Retour de valeur via echo + $()
# ─────────────────────────────────────────────
celsius_vers_fahrenheit() {
    local celsius="$1"
    # L'arithmétique entière bash avec $(( ))
    # La formule exacte donne parfois des décimales, mais bash ne fait que l'entier.
    # (37 * 9 / 5) + 32 = (333 / 5) + 32 = 66 + 32 = 98 (troncature entière)
    echo $(( (celsius * 9 / 5) + 32 ))
}

echo "Exercice 3 :"
celsius_vers_fahrenheit 0
celsius_vers_fahrenheit 100
celsius_vers_fahrenheit 37

# ─────────────────────────────────────────────
# Exercice 4 — somme_args avec $@
# ─────────────────────────────────────────────
somme_args() {
    local total=0
    # "$@" contient tous les arguments passés à la fonction, chacun séparé.
    # La boucle for les parcourt un par un.
    for n in "$@"; do
        (( total += n ))
    done
    echo "$total"
}

echo "Exercice 4 :"
somme_args 1 2 3
somme_args 10 20 30 40
somme_args    # doit afficher 0 (aucun argument)

# ─────────────────────────────────────────────
# Exercice 5 — Outil de notes
# ─────────────────────────────────────────────
NOTES_FILE="/tmp/notes_solutions_$$"
> "$NOTES_FILE"

# Ajoute une ligne au fichier de notes (>> = append)
note_ajouter() {
    echo "$1" >> "$NOTES_FILE"
}

# Affiche toutes les notes avec leur numéro de ligne
note_lister() {
    # cat -n ajoute des numéros de ligne
    cat -n "$NOTES_FILE"
}

# Affiche les notes contenant le motif (grep, insensible à la casse)
note_chercher() {
    grep -i "$1" "$NOTES_FILE"
}

# Retourne le nombre de notes (lignes dans le fichier)
note_compter() {
    wc -l < "$NOTES_FILE"
}

echo "Exercice 5 :"
note_ajouter "Apprendre bash"
note_ajouter "Faire les exercices"
note_ajouter "Réviser les boucles"

echo "--- Liste ---"
note_lister

echo "--- Recherche 'boucles' ---"
note_chercher "boucles"

echo "--- Nombre de notes ---"
note_compter

rm -f "$NOTES_FILE"

# ─────────────────────────────────────────────
# Bonus : notes.sh autonome (mini-CLI)
# ─────────────────────────────────────────────
# Voici comment structurer notes.sh pour l'utiliser en ligne de commande :
# ./notes.sh ajouter "Ma note"
# ./notes.sh lister
# ./notes.sh chercher "motif"
cat << 'SCRIPT_EXAMPLE'

=== Exemple de script notes.sh autonome ===

#!/bin/bash
NOTES_FILE="$HOME/.mes_notes.txt"
touch "$NOTES_FILE"

cmd_ajouter() {
    if [[ -z "$1" ]]; then echo "Usage : notes.sh ajouter <texte>"; exit 1; fi
    echo "$1" >> "$NOTES_FILE"
    echo "Note ajoutée."
}

cmd_lister() { cat -n "$NOTES_FILE"; }
cmd_chercher() { grep -i "$1" "$NOTES_FILE"; }
cmd_aide() { echo "Usage : $0 {ajouter|lister|chercher|aide} [args]"; }

case "$1" in
    ajouter)  cmd_ajouter "$2"  ;;
    lister)   cmd_lister        ;;
    chercher) cmd_chercher "$2" ;;
    aide|*)   cmd_aide          ;;
esac
SCRIPT_EXAMPLE
