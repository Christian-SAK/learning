#!/bin/bash
# Jour 5 — Solutions commentées

WORKDIR="/tmp/bash_jour5_sol_$$"
mkdir -p "$WORKDIR"

# ─────────────────────────────────────────────
# Exercice 1 — for sur une liste (somme)
# ─────────────────────────────────────────────
somme=0
# {1..10} génère la séquence 1 2 3 4 5 6 7 8 9 10
# (( somme += i )) effectue l'addition arithmétique
for i in {1..10}; do
    (( somme += i ))
done
echo "Exercice 1 : somme = $somme"

# ─────────────────────────────────────────────
# Exercice 2 — Renommer .jpeg en .jpg
# ─────────────────────────────────────────────
mkdir -p "$WORKDIR/photos"
for nom in vacances_ete vacances_hiver noel anniversaire; do
    touch "$WORKDIR/photos/${nom}.jpeg"
done

# ${fichier%.jpeg} : supprime le suffixe .jpeg (substitution de paramètre)
# mv renomme ensuite le fichier avec la nouvelle extension
for fichier in "$WORKDIR/photos/"*.jpeg; do
    mv "$fichier" "${fichier%.jpeg}.jpg"
done
echo "Exercice 2 : $(ls "$WORKDIR/photos/"*.jpg | wc -l) fichiers renommés en .jpg"

# ─────────────────────────────────────────────
# Exercice 3 — while + read pour CSV
# ─────────────────────────────────────────────
cat > "$WORKDIR/notes.csv" << 'EOF'
Alice,17
Bob,9
Charlie,14
Diana,11
Eve,18
Frank,7
EOF

nb_admis=0

# IFS=',' : définit la virgule comme séparateur de champs pour read
# read -r nom note : lit deux variables depuis chaque ligne
while IFS=',' read -r nom note; do
    if   [[ $note -ge 16 ]]; then mention="Très bien"
    elif [[ $note -ge 14 ]]; then mention="Bien"
    elif [[ $note -ge 12 ]]; then mention="Assez bien"
    elif [[ $note -ge 10 ]]; then mention="Passable"
    else                          mention="Insuffisant"
    fi

    echo "$nom : $mention"

    if [[ $note -ge 10 ]]; then
        (( nb_admis++ ))
    fi
done < "$WORKDIR/notes.csv"

echo "Exercice 3 : $nb_admis admis"

# ─────────────────────────────────────────────
# Exercice 4 — break et continue
# ─────────────────────────────────────────────
somme_partielle=0
for i in {1..20}; do
    # continue : sauter les multiples de 3
    # (( i % 3 )) retourne 0 (faux) si i est multiple de 3
    if (( i % 3 == 0 )); then
        continue
    fi
    # break : arrêter si la somme dépasse 50 AVANT d'ajouter
    if (( somme_partielle + i > 50 )); then
        break
    fi
    (( somme_partielle += i ))
done
echo "Exercice 4 : somme_partielle = $somme_partielle"

# ─────────────────────────────────────────────
# Exercice 5 — Tableaux
# ─────────────────────────────────────────────
langages=("Bash" "Python" "JavaScript" "Go" "Rust")

# ${#tableau[@]} : nombre d'éléments
nb_langages=${#langages[@]}

# Index 0 pour le premier
premier="${langages[0]}"

# Index -1 pour le dernier (bash 4.3+)
dernier="${langages[-1]}"

echo "Exercice 5 : $nb_langages langages, premier=$premier, dernier=$dernier"

# ─────────────────────────────────────────────
# Exercice 6 — Générateur de rapport
# ─────────────────────────────────────────────
mkdir -p "$WORKDIR/logs"
for jour in lundi mardi mercredi; do
    {
        echo "1 INFO démarrage"
        echo "2 ERROR erreur critique"
        echo "3 WARN avertissement"
    } > "$WORKDIR/logs/${jour}.log"
done

# Vider/créer le rapport
> "$WORKDIR/rapport.txt"

for fichier in "$WORKDIR/logs/"*.log; do
    # basename extrait le nom de fichier sans le chemin complet
    nom=$(basename "$fichier")
    # grep -c compte les lignes correspondantes directement
    nb_erreurs=$(grep -c "ERROR" "$fichier")
    echo "$nom : $nb_erreurs erreurs" >> "$WORKDIR/rapport.txt"
done

echo "Exercice 6 : rapport généré :"
cat "$WORKDIR/rapport.txt"

rm -rf "$WORKDIR"
