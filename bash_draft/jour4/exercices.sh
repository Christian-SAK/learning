#!/bin/bash
# Jour 4 — Exercices : conditions & tests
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

# ─────────────────────────────────────────────
# Exercice 1 — Tests sur les chaînes
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 1 : Tests sur les chaînes ==="

# TODO: Complète la fonction 'saluer' :
#       - Si le prénom vaut "Alice", retourner "Bonjour Alice, accès admin !"
#       - Si le prénom est vide, retourner "Prénom manquant"
#       - Sinon retourner "Bonjour <prénom> !"
#       Stocke le résultat dans la variable 'resultat' (pas echo)
saluer() {
    local prenom="$1"
    local resultat=""
    # TODO: implémente la logique ici avec if/elif/else


    echo "$resultat"
}

assert_eq "Salutation admin" "Bonjour Alice, accès admin !" "$(saluer "Alice")"
assert_eq "Prénom vide" "Prénom manquant" "$(saluer "")"
assert_eq "Salutation normale" "Bonjour Bob !" "$(saluer "Bob")"

# ─────────────────────────────────────────────
# Exercice 2 — Tests numériques
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 2 : Tests numériques ==="

# TODO: Complète la fonction 'mention' qui prend une note (0-20) et retourne :
#       - "Très bien"  si note >= 16
#       - "Bien"       si note >= 14
#       - "Assez bien" si note >= 12
#       - "Passable"   si note >= 10
#       - "Insuffisant" sinon
mention() {
    local note="$1"
    # TODO: implémente avec if/elif/else


}

assert_eq "20/20 → Très bien"   "Très bien"   "$(mention 20)"
assert_eq "14/20 → Bien"        "Bien"         "$(mention 14)"
assert_eq "12/20 → Assez bien"  "Assez bien"   "$(mention 12)"
assert_eq "10/20 → Passable"    "Passable"     "$(mention 10)"
assert_eq "5/20 → Insuffisant"  "Insuffisant"  "$(mention 5)"

# ─────────────────────────────────────────────
# Exercice 3 — Tests sur les fichiers
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 3 : Tests sur les fichiers ==="

WORKDIR="/tmp/bash_jour4_$$"
mkdir -p "$WORKDIR"
echo "contenu" > "$WORKDIR/existant.txt"
chmod 444 "$WORKDIR/readonly.txt" 2>/dev/null
echo "données" > "$WORKDIR/readonly.txt"
chmod 444 "$WORKDIR/readonly.txt"
mkdir -p "$WORKDIR/mondossier"

# TODO: Complète la fonction 'verifier_chemin' qui prend un chemin et retourne :
#       - "fichier lisible"     si c'est un fichier régulier et lisible
#       - "dossier"             si c'est un répertoire
#       - "n'existe pas"        si le chemin n'existe pas
verifier_chemin() {
    local chemin="$1"
    # TODO: implémente avec if/elif/else


}

assert_eq "Fichier existant" "fichier lisible" "$(verifier_chemin "$WORKDIR/existant.txt")"
assert_eq "Dossier" "dossier" "$(verifier_chemin "$WORKDIR/mondossier")"
assert_eq "Inexistant" "n'existe pas" "$(verifier_chemin "$WORKDIR/fantome.txt")"

# ─────────────────────────────────────────────
# Exercice 4 — Opérateurs logiques && et ||
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 4 : Opérateurs logiques ==="

# TODO: Complète la fonction 'acces_autorise' qui prend (age, abonnement).
#       Retourne "autorisé" si age >= 18 ET abonnement == "premium"
#       Retourne "refusé" sinon.
acces_autorise() {
    local age="$1"
    local abonnement="$2"
    # TODO: utilise && dans le test [[ ]]


}

assert_eq "18 ans + premium → autorisé" "autorisé" "$(acces_autorise 18 premium)"
assert_eq "17 ans + premium → refusé"   "refusé"   "$(acces_autorise 17 premium)"
assert_eq "25 ans + gratuit → refusé"   "refusé"   "$(acces_autorise 25 gratuit)"

# ─────────────────────────────────────────────
# Exercice 5 — case
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 5 : case ==="

# TODO: Complète la fonction 'jour_semaine' qui prend un numéro (1-7) et retourne :
#       1 → "Lundi", 2 → "Mardi", 3 → "Mercredi", 4 → "Jeudi",
#       5 → "Vendredi", 6 → "Samedi", 7 → "Dimanche"
#       Autre → "Numéro invalide"
#       Utilise un case, pas une chaîne de if.
jour_semaine() {
    local numero="$1"
    # TODO: implémente avec case


}

assert_eq "1 → Lundi"           "Lundi"           "$(jour_semaine 1)"
assert_eq "5 → Vendredi"        "Vendredi"         "$(jour_semaine 5)"
assert_eq "7 → Dimanche"        "Dimanche"         "$(jour_semaine 7)"
assert_eq "9 → Numéro invalide" "Numéro invalide"  "$(jour_semaine 9)"

# ─────────────────────────────────────────────
# Exercice 6 — Script de vérification d'environnement
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 6 : Vérificateur d'environnement ==="
echo "(Résultat visuel — pas de test automatique)"

# TODO: Écris un script qui vérifie les éléments suivants et affiche
#       "[OK]" ou "[MANQUANT]" pour chacun :
#   1. La variable d'environnement HOME est définie et non vide
#   2. Le fichier /etc/hostname existe
#   3. Le dossier /tmp est accessible en écriture
#   4. La commande 'git' est disponible (Indice : command -v git)


# ─────────────────────────────────────────────
# Nettoyage et bilan
# ─────────────────────────────────────────────
rm -rf "$WORKDIR"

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
