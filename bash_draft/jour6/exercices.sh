#!/bin/bash
# Jour 6 — Exercices : fonctions & arguments
# Exécute ce fichier avec : bash exercices.sh

TESTS_REUSSIS=0
TESTS_ECHOUES=0

assert_eq() {
    local description="$1"
    local attendu="$2"
    local obtenu="$3"
    if [[ "$obtenu" == "$attendu" ]]; then
        echo "  [OK] $description"
        ((TESTS_REUSSIS++))
    else
        echo "  [ECHEC] $description"
        echo "         Attendu : '$attendu'"
        echo "         Obtenu  : '$obtenu'"
        ((TESTS_ECHOUES++))
    fi
}

assert_contains() {
    local description="$1"
    local motif="$2"
    local texte="$3"
    if [[ "$texte" == *"$motif"* ]]; then
        echo "  [OK] $description"
        ((TESTS_REUSSIS++))
    else
        echo "  [ECHEC] $description"
        echo "         '$texte' ne contient pas '$motif'"
        ((TESTS_ECHOUES++))
    fi
}

assert_true() {
    local description="$1"
    local condition="$2"
    if eval "$condition"; then
        echo "  [OK] $description"
        ((TESTS_REUSSIS++))
    else
        echo "  [ECHEC] $description"
        ((TESTS_ECHOUES++))
    fi
}

# ─────────────────────────────────────────────
# Exercice 1 — Fonctions de base
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 1 : Fonctions de base ==="

# TODO: Écris une fonction 'maximum' qui prend deux nombres en argument
#       et affiche (echo) le plus grand des deux.
#       Si les deux sont égaux, affiche l'un ou l'autre.


assert_eq "max(3, 7) = 7"   "7" "$(maximum 3 7)"
assert_eq "max(10, 2) = 10" "10" "$(maximum 10 2)"
assert_eq "max(5, 5) = 5"   "5"  "$(maximum 5 5)"

# ─────────────────────────────────────────────
# Exercice 2 — Variables locales
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 2 : Variables locales ==="

resultat_global="original"

# TODO: Écris une fonction 'modifier_local' qui :
#       1. Déclare une variable locale 'resultat_global' avec la valeur "modifié"
#       2. Affiche cette valeur locale
# La variable globale 'resultat_global' ne doit PAS être modifiée.


modifier_local
assert_eq "La variable globale n'est pas modifiée" "original" "$resultat_global"

# ─────────────────────────────────────────────
# Exercice 3 — Retourner une valeur avec echo + $()
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 3 : Retour de valeur ==="

# TODO: Écris une fonction 'celsius_vers_fahrenheit' qui prend une température
#       en Celsius et affiche la valeur en Fahrenheit.
#       Formule : F = (C * 9 / 5) + 32
#       Utilise l'arithmétique bash : $(( ... ))


assert_eq "0°C = 32°F"   "32"  "$(celsius_vers_fahrenheit 0)"
assert_eq "100°C = 212°F" "212" "$(celsius_vers_fahrenheit 100)"
assert_eq "37°C = 98°F"  "98"  "$(celsius_vers_fahrenheit 37)"

# ─────────────────────────────────────────────
# Exercice 4 — $#, $@, $1…
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 4 : Arguments de fonction ==="

# TODO: Écris une fonction 'somme_args' qui prend un nombre variable d'arguments
#       et retourne (echo) leur somme.
#       Indice : parcours $@ avec une boucle for


assert_eq "somme_args 1 2 3 = 6"       "6"  "$(somme_args 1 2 3)"
assert_eq "somme_args 10 20 30 40 = 100" "100" "$(somme_args 10 20 30 40)"
assert_eq "somme_args (vide) = 0"       "0"  "$(somme_args)"

# ─────────────────────────────────────────────
# Exercice 5 — Projet : outil de notes en ligne de commande
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 5 : Outil de notes (mini-CLI) ==="

# Tu vas compléter le fichier notes.sh ci-dessous (en le créant dans ce dossier)
# Pour l'instant, les tests appelleront les fonctions directement.

NOTES_FILE="/tmp/notes_exercice_$$"
> "$NOTES_FILE"    # créer/vider le fichier

# TODO: Implémente les 4 fonctions suivantes :

# 'note_ajouter <texte>' : ajoute une ligne dans $NOTES_FILE


# 'note_lister' : affiche toutes les notes numérotées (cat -n ou nl)


# 'note_chercher <motif>' : affiche les notes contenant le motif (grep)


# 'note_compter' : affiche (echo) le nombre de notes


note_ajouter "Apprendre bash"
note_ajouter "Faire les exercices"
note_ajouter "Réviser les boucles"

assert_eq "3 notes enregistrées" "3" "$(note_compter)"
assert_contains "La liste contient 'Apprendre'" "Apprendre" "$(note_lister)"
assert_contains "Chercher 'boucles' trouve la note" "boucles" "$(note_chercher "boucles")"

note_ajouter "Pratiquer les fonctions"
assert_eq "4 notes après ajout" "4" "$(note_compter)"

rm -f "$NOTES_FILE"

# ─────────────────────────────────────────────
# Bilan
# ─────────────────────────────────────────────
echo ""
echo "════════════════════════════════"
echo " Résultats : $TESTS_REUSSIS OK  /  $TESTS_ECHOUES échoués"
echo "════════════════════════════════"
if [[ $TESTS_ECHOUES -eq 0 ]]; then
    echo " Félicitations ! Tous les tests passent."
else
    echo " Relis cours.md et corrige les TODO."
fi
echo ""
