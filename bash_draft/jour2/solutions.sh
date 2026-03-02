#!/bin/bash
# Jour 2 — Solutions commentées

WORKDIR="/tmp/bash_jour2_sol_$$"
mkdir -p "$WORKDIR"
cd "$WORKDIR"

# ─────────────────────────────────────────────
# Exercice 1 — Créer une arborescence
# ─────────────────────────────────────────────
# mkdir accepte plusieurs chemins en même temps.
# -p crée tous les répertoires parents manquants.
mkdir -p projet/src projet/docs projet/tests
echo "Exercice 1 : arborescence créée"

# ─────────────────────────────────────────────
# Exercice 2 — Copier un fichier
# ─────────────────────────────────────────────
echo "documentation" > projet/docs/readme.txt

# cp source destination
cp projet/docs/readme.txt projet/docs/readme_backup.txt
echo "Exercice 2 : fichier copié"

# ─────────────────────────────────────────────
# Exercice 3 — Renommer avec mv
# ─────────────────────────────────────────────
echo "ancien nom" > projet/src/ancien.py

# mv avec deux arguments : mv ancien nouveau
# Quand la destination n'est pas un répertoire existant, mv renomme le fichier.
mv projet/src/ancien.py projet/src/nouveau.py
echo "Exercice 3 : fichier renommé"

# ─────────────────────────────────────────────
# Exercice 4 — Wildcards
# ─────────────────────────────────────────────
touch projet/src/main.py projet/src/utils.py projet/src/module_a.py projet/src/module_b.py
touch projet/src/module_c.py projet/src/config.json projet/src/notes.txt

# Le wildcard *.py correspond à tous les fichiers se terminant par .py
# dans le répertoire courant (ici projet/src/)
cp projet/src/*.py projet/tests/
echo "Exercice 4 : fichiers .py copiés"

# ─────────────────────────────────────────────
# Exercice 5 — Organisateur de fichiers
# ─────────────────────────────────────────────
mkdir -p depot
touch depot/photo1.jpg depot/photo2.jpg depot/photo3.jpg
touch depot/rapport.pdf depot/contrat.pdf
touch depot/script.sh depot/setup.sh
touch depot/notes.txt

# Créer les sous-dossiers de destination
mkdir -p depot/images depot/documents depot/scripts depot/textes

# mv avec wildcard : déplace tous les fichiers correspondant au motif
mv depot/*.jpg  depot/images/
mv depot/*.pdf  depot/documents/
mv depot/*.sh   depot/scripts/
mv depot/*.txt  depot/textes/

echo "Exercice 5 : fichiers organisés"
echo ""
echo "Arborescence finale :"
ls -R depot/

cd ~
rm -rf "$WORKDIR"
