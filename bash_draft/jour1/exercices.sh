#!/bin/bash
# Jour 1 — Exercices : variables, echo, read
# Exécute ce fichier avec : bash exercices.sh
# Complète chaque TODO puis relance le script pour voir si les tests passent.

# ─────────────────────────────────────────────
# Système de tests automatiques (ne pas modifier)
# ─────────────────────────────────────────────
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
        echo "         Texte '$texte' ne contient pas '$motif'"
        ((TESTS_ECHOUES++))
    fi
}

# ─────────────────────────────────────────────
# Exercice 1 — Déclarer des variables
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 1 : Variables ==="

# TODO: Déclare une variable 'ville' avec la valeur "Paris"

# TODO: Déclare une variable 'population' avec la valeur 2161000


assert_eq "La variable 'ville' vaut 'Paris'" "Paris" "$ville"
assert_eq "La variable 'population' vaut 2161000" "2161000" "$population"

# ─────────────────────────────────────────────
# Exercice 2 — echo et interpolation
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 2 : echo ==="

# TODO: Stocke dans la variable 'message' la phrase :
#       "La ville de Paris a une population de 2161000 habitants."
#       Utilise les variables $ville et $population (pas de valeurs en dur).


assert_eq "Le message utilise les variables" \
    "La ville de Paris a une population de 2161000 habitants." \
    "$message"

# ─────────────────────────────────────────────
# Exercice 3 — Guillemets simples vs doubles
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 3 : Guillemets ==="

animal="chat"

# TODO: Stocke dans 'avec_double' la sortie de : echo "Mon animal : $animal"
#       (utilise une sous-commande $(...) )


# TODO: Stocke dans 'avec_simple' la sortie de : echo 'Mon animal : $animal'


assert_eq "Guillemets doubles interpolent la variable" \
    "Mon animal : chat" "$avec_double"
assert_eq "Guillemets simples n'interpolent pas" \
    'Mon animal : $animal' "$avec_simple"

# ─────────────────────────────────────────────
# Exercice 4 — Variables de l'environnement
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 4 : Variables spéciales ==="

# TODO: Stocke dans 'utilisateur' le nom de l'utilisateur courant (via $USER)


# TODO: Stocke dans 'repertoire' le répertoire personnel (via $HOME)


assert_eq "L'utilisateur courant est bien $USER" "$USER" "$utilisateur"
assert_eq "Le répertoire personnel est bien $HOME" "$HOME" "$repertoire"

# ─────────────────────────────────────────────
# Exercice 5 — Script interactif (pas de test automatique)
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 5 : Script interactif ==="
echo "(Cet exercice ne peut pas être testé automatiquement — vérifie visuellement)"
echo ""

# TODO: Écris ici un bloc qui :
#   1. Demande à l'utilisateur son prénom avec read -p
#   2. Demande son pays de résidence avec read -p
#   3. Affiche : "Bienvenue [prénom] depuis [pays] !"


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
    echo " Relis cours.md et corrige les TODO en rouge."
fi
echo ""
