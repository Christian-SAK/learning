#!/bin/bash
# Jour 7 — Tests automatiques pour backup.sh
# Exécute ce fichier avec : bash tester_backup.sh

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

assert_exit_nonzero() {
    local description="$1"
    local commande="$2"
    if eval "$commande" &>/dev/null; then
        echo "  [ECHEC] $description (aurait dû échouer)"
        ((TESTS_ECHOUES++))
    else
        echo "  [OK] $description (échec attendu)"
        ((TESTS_REUSSIS++))
    fi
}

SCRIPT="$(dirname "$0")/backup.sh"
WORKDIR="/tmp/backup_tests_$$"
mkdir -p "$WORKDIR"

# Créer une source de test avec des fichiers
SOURCE="$WORKDIR/source"
DEST="$WORKDIR/dest"
mkdir -p "$SOURCE/sous_dossier"
echo "fichier 1" > "$SOURCE/fichier1.txt"
echo "fichier 2" > "$SOURCE/fichier2.txt"
echo "données"   > "$SOURCE/sous_dossier/data.csv"

echo ""
echo "=== Test 1 : Arguments manquants ==="
assert_exit_nonzero "Sans arguments → exit non-zéro" "bash '$SCRIPT'"
assert_exit_nonzero "Sans --dest → exit non-zéro"    "bash '$SCRIPT' --source '$SOURCE'"
assert_exit_nonzero "Source inexistante → exit non-zéro" "bash '$SCRIPT' --source /inexistant --dest '$DEST'"

echo ""
echo "=== Test 2 : Sauvegarde normale ==="
bash "$SCRIPT" --source "$SOURCE" --dest "$DEST" --keep 3
exit_code=$?

assert_eq "backup.sh se termine avec exit 0" "0" "$exit_code"

nb_sauvegardes=$(ls -d "$DEST/source_"* 2>/dev/null | wc -l)
assert_eq "1 sauvegarde créée" "1" "$nb_sauvegardes"

sauvegarde=$(ls -d "$DEST/source_"* 2>/dev/null | head -1)
assert_true "La sauvegarde contient fichier1.txt" "[ -f '$sauvegarde/fichier1.txt' ]"
assert_true "La sauvegarde contient fichier2.txt" "[ -f '$sauvegarde/fichier2.txt' ]"
assert_true "La sauvegarde contient sous_dossier/data.csv" "[ -f '$sauvegarde/sous_dossier/data.csv' ]"

nb_logs=$(ls "$DEST/backup_"*.log 2>/dev/null | wc -l)
assert_eq "1 fichier log créé" "1" "$nb_logs"

echo ""
echo "=== Test 3 : Nettoyage des anciennes sauvegardes ==="

# Créer 4 sauvegardes supplémentaires (total = 5, keep = 3 → 2 à supprimer)
for i in 2 3 4 5; do
    sleep 1
    bash "$SCRIPT" --source "$SOURCE" --dest "$DEST" --keep 3 2>/dev/null
done

nb_total=$(ls -d "$DEST/source_"* 2>/dev/null | wc -l)
assert_eq "Après 5 sauvegardes avec keep=3, il en reste 3" "3" "$nb_total"

echo ""
echo "=== Test 4 : --keep par défaut ==="
DEST2="$WORKDIR/dest2"
bash "$SCRIPT" --source "$SOURCE" --dest "$DEST2" 2>/dev/null
assert_true "Destination créée automatiquement" "[ -d '$DEST2' ]"

echo ""
echo "════════════════════════════════"
echo " Résultats : $TESTS_REUSSIS OK  /  $TESTS_ECHOUES échoués"
echo "════════════════════════════════"
if [[ $TESTS_ECHOUES -eq 0 ]]; then
    echo " Félicitations ! Ton backup.sh est fonctionnel."
else
    echo " Relis cours.md, backup.sh et corrige les TODO."
fi
echo ""

rm -rf "$WORKDIR"
