#!/bin/bash
# Jour 2 — Exercices : fichiers & navigation
# Exécute ce fichier avec : bash exercices.sh

TESTS_REUSSIS=0
TESTS_ECHOUES=0

assert_true() {
    local description="$1"
    local condition="$2"
    if eval "$condition"; then
        echo "  [OK] $description"
        ((TESTS_REUSSIS++))
    else
        echo "  [ECHEC] $description (condition : $condition)"
        ((TESTS_ECHOUES++))
    fi
}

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

# Répertoire de travail temporaire pour les exercices
WORKDIR="/tmp/bash_jour2_$$"
mkdir -p "$WORKDIR"
cd "$WORKDIR"

# ─────────────────────────────────────────────
# Exercice 1 — Créer une arborescence
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 1 : mkdir ==="
echo "Crée l'arborescence suivante dans le répertoire courant ($WORKDIR) :"
echo "  projet/"
echo "  ├── src/"
echo "  ├── docs/"
echo "  └── tests/"

# TODO: En une seule commande mkdir, crée les trois sous-dossiers
#       projet/src, projet/docs et projet/tests
#       (Indice : mkdir peut prendre plusieurs chemins en argument,
#        et l'option -p crée les parents manquants)


assert_true "projet/src existe" "[ -d '$WORKDIR/projet/src' ]"
assert_true "projet/docs existe" "[ -d '$WORKDIR/projet/docs' ]"
assert_true "projet/tests existe" "[ -d '$WORKDIR/projet/tests' ]"

# ─────────────────────────────────────────────
# Exercice 2 — Créer des fichiers et les copier
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 2 : cp ==="

# Création de fichiers de départ (déjà faite pour toi)
echo "code python" > projet/src/main.py
echo "code python" > projet/src/utils.py
echo "documentation" > projet/docs/readme.txt

# TODO: Copie le fichier projet/docs/readme.txt vers projet/docs/readme_backup.txt


assert_true "readme_backup.txt existe" "[ -f '$WORKDIR/projet/docs/readme_backup.txt' ]"
assert_true "readme.txt existe toujours" "[ -f '$WORKDIR/projet/docs/readme.txt' ]"

# ─────────────────────────────────────────────
# Exercice 3 — Renommer avec mv
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 3 : mv (renommer) ==="

echo "ancien nom" > projet/src/ancien.py

# TODO: Renomme projet/src/ancien.py en projet/src/nouveau.py


assert_true "nouveau.py existe" "[ -f '$WORKDIR/projet/src/nouveau.py' ]"
assert_true "ancien.py a disparu" "[ ! -f '$WORKDIR/projet/src/ancien.py' ]"

# ─────────────────────────────────────────────
# Exercice 4 — Wildcards
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 4 : Wildcards ==="

# Création de fichiers variés
touch projet/src/module_a.py projet/src/module_b.py projet/src/module_c.py
touch projet/src/config.json projet/src/notes.txt

# TODO: Copie TOUS les fichiers .py de projet/src/ vers projet/tests/
#       (utilise un wildcard, pas une liste manuelle)


py_count=$(ls projet/tests/*.py 2>/dev/null | wc -l)
assert_eq "4 fichiers .py copiés dans tests/" "4" "$py_count"
assert_true "config.json n'est PAS dans tests/" "[ ! -f '$WORKDIR/projet/tests/config.json' ]"

# ─────────────────────────────────────────────
# Exercice 5 — Projet pratique : organisateur de fichiers
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 5 : Organisateur de fichiers ==="

# Création d'un dossier avec des fichiers en vrac
mkdir -p depot
touch depot/photo1.jpg depot/photo2.jpg depot/photo3.jpg
touch depot/rapport.pdf depot/contrat.pdf
touch depot/script.sh depot/setup.sh
touch depot/notes.txt

# TODO: Dans le dossier depot/, crée les sous-dossiers :
#       images/, documents/, scripts/, textes/


# TODO: Déplace tous les .jpg dans depot/images/


# TODO: Déplace tous les .pdf dans depot/documents/


# TODO: Déplace tous les .sh dans depot/scripts/


# TODO: Déplace tous les .txt dans depot/textes/


assert_true "photo1.jpg dans images/" "[ -f '$WORKDIR/depot/images/photo1.jpg' ]"
assert_true "photo2.jpg dans images/" "[ -f '$WORKDIR/depot/images/photo2.jpg' ]"
assert_true "rapport.pdf dans documents/" "[ -f '$WORKDIR/depot/documents/rapport.pdf' ]"
assert_true "script.sh dans scripts/" "[ -f '$WORKDIR/depot/scripts/script.sh' ]"
assert_true "notes.txt dans textes/" "[ -f '$WORKDIR/depot/textes/notes.txt' ]"

# ─────────────────────────────────────────────
# Nettoyage et bilan
# ─────────────────────────────────────────────
cd ~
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
