#!/bin/bash
# Jour 5 — Exercices : boucles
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

WORKDIR="/tmp/bash_jour5_$$"
mkdir -p "$WORKDIR"

# ─────────────────────────────────────────────
# Exercice 1 — for sur une liste
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 1 : for sur une liste ==="

# TODO: En utilisant une boucle for, calcule la somme des nombres de 1 à 10.
#       Stocke le résultat dans la variable 'somme'.
somme=0
# TODO: écris la boucle for ici


assert_eq "Somme de 1 à 10 = 55" "55" "$somme"

# ─────────────────────────────────────────────
# Exercice 2 — for sur des fichiers
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 2 : for sur des fichiers ==="

# Création de fichiers de test
mkdir -p "$WORKDIR/photos"
for nom in vacances_ete vacances_hiver noel anniversaire; do
    touch "$WORKDIR/photos/${nom}.jpeg"
done

# TODO: En utilisant une boucle for et des wildcards,
#       renomme tous les fichiers .jpeg du dossier $WORKDIR/photos/
#       en .jpg (remplace l'extension .jpeg par .jpg).
#       Indice : pour extraire le nom sans extension → ${fichier%.jpeg}


nb_jpg=$(ls "$WORKDIR/photos/"*.jpg 2>/dev/null | wc -l)
nb_jpeg=$(ls "$WORKDIR/photos/"*.jpeg 2>/dev/null | wc -l)
assert_eq "4 fichiers .jpg créés" "4" "$nb_jpg"
assert_eq "0 fichier .jpeg restant" "0" "$nb_jpeg"

# ─────────────────────────────────────────────
# Exercice 3 — while pour lire un fichier
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 3 : while + read ==="

cat > "$WORKDIR/notes.csv" << 'EOF'
Alice,17
Bob,9
Charlie,14
Diana,11
Eve,18
Frank,7
EOF

# TODO: Lis le fichier $WORKDIR/notes.csv ligne par ligne avec while + read.
#       Pour chaque élève, affiche :
#       "Alice : Très bien" (ou la mention correspondante selon jour 4)
#       Utilise IFS=',' pour séparer nom et note dans read.
#       Stocke dans la variable 'nb_admis' le nombre d'élèves avec note >= 10.
nb_admis=0
# TODO: écris la boucle while ici


assert_eq "4 élèves admis (>= 10)" "4" "$nb_admis"

# ─────────────────────────────────────────────
# Exercice 4 — break et continue
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 4 : break et continue ==="

# TODO: En utilisant une boucle for sur {1..20} :
#       - Ignore les multiples de 3 (avec continue)
#       - Arrête la boucle dès que la somme dépasse 50 (avec break)
#       Stocke la somme finale dans 'somme_partielle'.
somme_partielle=0
# TODO: écris la boucle ici


# La somme de 1+2+4+5+7+8+10+11 = 48, puis on ajoute 13 → 61 > 50
# Donc on s'arrête avant d'ajouter 13, somme = 48
# Vérifions : 1+2+4+5+7+8+10+11 = 48
assert_eq "Somme partielle (multiples de 3 exclus, arrêt > 50)" "48" "$somme_partielle"

# ─────────────────────────────────────────────
# Exercice 5 — Tableaux
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 5 : Tableaux ==="

# TODO: Déclare un tableau 'langages' contenant :
#       "Bash", "Python", "JavaScript", "Go", "Rust"


# TODO: Stocke dans 'nb_langages' le nombre d'éléments du tableau


# TODO: Stocke dans 'premier' le premier élément et 'dernier' le dernier
#       (Indice pour le dernier : ${langages[-1]} ou ${langages[$((nb_langages-1))]})


assert_eq "5 langages dans le tableau" "5" "$nb_langages"
assert_eq "Premier langage : Bash" "Bash" "$premier"
assert_eq "Dernier langage : Rust" "Rust" "$dernier"

# ─────────────────────────────────────────────
# Exercice 6 — Projet : générateur de rapport
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 6 : Générateur de rapport ==="

# Création d'une arborescence de logs à analyser
mkdir -p "$WORKDIR/logs"
for jour in lundi mardi mercredi; do
    {
        echo "$(( RANDOM % 10 + 1 )) INFO démarrage"
        echo "$(( RANDOM % 5 )) ERROR erreur critique"
        echo "$(( RANDOM % 8 + 2 )) WARN avertissement"
    } > "$WORKDIR/logs/${jour}.log"
done

# TODO: Écris une boucle for qui parcourt tous les fichiers .log de $WORKDIR/logs/
#       Pour chaque fichier, écris dans $WORKDIR/rapport.txt une ligne de la forme :
#       "lundi.log : X erreurs"
#       où X est le nombre de lignes contenant "ERROR"
#       (Indice : basename pour extraire le nom du fichier sans son chemin)


assert_true "rapport.txt existe" "[ -f '$WORKDIR/rapport.txt' ]"
nb_lignes_rapport=$(wc -l < "$WORKDIR/rapport.txt")
assert_eq "rapport.txt contient 3 lignes" "3" "$nb_lignes_rapport"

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
