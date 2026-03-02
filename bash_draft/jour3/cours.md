# Jour 3 — Flux & Redirections

## 1. Les trois flux standard

Chaque processus Linux possède trois flux de données :

| Flux    | Numéro | Description               |
|---------|--------|---------------------------|
| stdin   | 0      | Entrée standard (clavier) |
| stdout  | 1      | Sortie standard (écran)   |
| stderr  | 2      | Sortie d'erreur (écran)   |

---

## 2. Redirection de la sortie

```bash
echo "Bonjour" > fichier.txt       # redirige stdout → fichier (écrase)
echo "Bonjour" >> fichier.txt      # redirige stdout → fichier (ajoute à la fin)
ls /inexistant 2> erreurs.txt      # redirige stderr → fichier
ls /inexistant 2>> erreurs.txt     # ajoute stderr au fichier
ls /inexistant 2>/dev/null         # ignorer les erreurs (/dev/null = trou noir)
commande > out.txt 2>&1            # stdout ET stderr dans le même fichier
```

---

## 3. Redirection de l'entrée

```bash
wc -l < fichier.txt        # lire stdin depuis un fichier
sort < noms.txt             # trier les lignes d'un fichier
```

---

## 4. Le pipe |

Le pipe connecte la **sortie d'une commande** à l'**entrée de la suivante**.

```bash
cat fichier.txt | grep "erreur"         # filtrer les lignes contenant "erreur"
ls -l | sort -k5 -n                     # trier par taille (colonne 5)
cat logs.txt | grep "ERROR" | wc -l     # compter les lignes d'erreur
```

---

## 5. Commandes de traitement de texte

### grep — filtrer des lignes
```bash
grep "motif" fichier.txt        # lignes contenant "motif"
grep -i "motif" fichier.txt     # sans distinction majuscules/minuscules
grep -v "motif" fichier.txt     # lignes NE contenant PAS "motif"
grep -n "motif" fichier.txt     # afficher le numéro de ligne
grep -c "motif" fichier.txt     # compter les lignes correspondantes
```

### cut — extraire des colonnes
```bash
cut -d':' -f1 /etc/passwd       # champ 1 du fichier /etc/passwd (délimiteur :)
cut -d',' -f2,3 data.csv        # champs 2 et 3 d'un CSV
cut -c1-5 fichier.txt           # caractères 1 à 5 de chaque ligne
```

### sort — trier
```bash
sort fichier.txt                # tri alphabétique
sort -n fichier.txt             # tri numérique
sort -r fichier.txt             # tri inversé
sort -u fichier.txt             # tri + suppression des doublons
sort -t',' -k2 data.csv         # trier par colonne 2 (délimiteur ,)
```

### uniq — dédoublonner
```bash
sort fichier.txt | uniq         # supprimer les doublons (nécessite tri préalable)
sort fichier.txt | uniq -c      # compter les occurrences
sort fichier.txt | uniq -d      # afficher uniquement les doublons
```

### wc — compter
```bash
wc -l fichier.txt       # nombre de lignes
wc -w fichier.txt       # nombre de mots
wc -c fichier.txt       # nombre de caractères/octets
```

### tee — dupliquer la sortie
```bash
commande | tee fichier.txt          # afficher ET enregistrer dans un fichier
commande | tee -a fichier.txt       # idem mais en ajoutant (append)
```

---

## 6. Exemple complet : analyse de logs

```bash
# Compter les erreurs dans un fichier de log
grep "ERROR" app.log | wc -l

# Extraire les IP et les trier par fréquence
cut -d' ' -f1 access.log | sort | uniq -c | sort -rn | head -10

# Sauvegarder les erreurs dans un fichier
grep "ERROR" app.log | tee erreurs.log | wc -l
```

---

## Exercices du jour

L'exercice génère un faux fichier de logs et te demande d'en extraire
des informations avec les outils vus aujourd'hui.

Lance : `bash exercices.sh`
