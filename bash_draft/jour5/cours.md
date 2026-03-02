# Jour 5 — Boucles

## 1. La boucle for

### Itérer sur une liste de valeurs
```bash
for couleur in rouge vert bleu; do
    echo "Couleur : $couleur"
done
```

### Itérer sur des fichiers avec wildcard
```bash
for fichier in *.txt; do
    echo "Traitement de $fichier"
done
```

### Itérer sur une plage de nombres (séquence)
```bash
for i in {1..5}; do
    echo "Itération $i"
done

# Avec un pas
for i in {0..20..5}; do    # 0, 5, 10, 15, 20
    echo "$i"
done
```

### Style C (incrémentation explicite)
```bash
for (( i=0; i<5; i++ )); do
    echo "i = $i"
done
```

### Itérer sur un tableau
```bash
fruits=("pomme" "banane" "cerise")
for fruit in "${fruits[@]}"; do
    echo "$fruit"
done
```

---

## 2. La boucle while

S'exécute **tant que** la condition est vraie.

```bash
compteur=0
while [[ $compteur -lt 5 ]]; do
    echo "compteur = $compteur"
    ((compteur++))
done
```

### Lire un fichier ligne par ligne
```bash
while IFS= read -r ligne; do
    echo "Ligne : $ligne"
done < fichier.txt
```

> `IFS=` évite de supprimer les espaces en début/fin de ligne.  
> `-r` désactive l'interprétation des backslashes.

---

## 3. La boucle until

S'exécute **jusqu'à ce que** la condition soit vraie (inverse de while).

```bash
tentatives=0
until [[ $tentatives -ge 3 ]]; do
    echo "Tentative $tentatives"
    ((tentatives++))
done
```

---

## 4. break et continue

```bash
for i in {1..10}; do
    if [[ $i -eq 5 ]]; then
        break        # quitter la boucle
    fi
    if [[ $i -eq 3 ]]; then
        continue     # passer à l'itération suivante
    fi
    echo "$i"
done
# Affiche : 1 2 4  (3 sauté, arrêt à 5)
```

---

## 5. Tableaux (arrays)

```bash
# Déclaration
jours=("Lundi" "Mardi" "Mercredi" "Jeudi" "Vendredi")

# Accès par index (commence à 0)
echo "${jours[0]}"         # Lundi
echo "${jours[2]}"         # Mercredi

# Longueur
echo "${#jours[@]}"        # 5

# Tous les éléments
echo "${jours[@]}"         # Lundi Mardi Mercredi Jeudi Vendredi

# Ajouter un élément
jours+=("Samedi")

# Itérer
for jour in "${jours[@]}"; do
    echo "$jour"
done
```

---

## 6. Substitution de commande dans une boucle

```bash
# Itérer sur la sortie d'une commande
for fichier in $(ls *.log 2>/dev/null); do
    echo "Log trouvé : $fichier"
done

# Mieux : utiliser un while + read pour les noms avec espaces
ls *.log 2>/dev/null | while IFS= read -r fichier; do
    echo "Log trouvé : $fichier"
done
```

---

## Référence rapide

| Boucle   | Quand l'utiliser                                  |
|----------|---------------------------------------------------|
| `for`    | Itérer sur une liste connue ou des fichiers       |
| `while`  | Répéter tant qu'une condition est vraie           |
| `until`  | Répéter jusqu'à ce qu'une condition soit vraie    |
| `break`  | Sortir immédiatement de la boucle                 |
| `continue` | Passer à l'itération suivante                  |

---

## Exercices du jour

Tu vas traiter des fichiers en lot : renommage automatique, génération
de rapports et analyse par boucle.

Lance : `bash exercices.sh`
