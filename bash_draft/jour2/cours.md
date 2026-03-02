# Jour 2 — Fichiers & Navigation

## 1. Se repérer dans l'arborescence

```bash
pwd           # Print Working Directory — affiche où tu es
ls            # lister le contenu du répertoire courant
ls -l         # format long (permissions, taille, date)
ls -a         # inclut les fichiers cachés (commençant par .)
ls -lh        # tailles lisibles (KB, MB…)
ls /tmp       # lister un autre répertoire sans s'y déplacer
```

---

## 2. Se déplacer : cd

```bash
cd /home/alice          # chemin absolu (depuis la racine /)
cd Documents            # chemin relatif (depuis le répertoire courant)
cd ..                   # remonter d'un niveau
cd ../..                # remonter de deux niveaux
cd ~                    # aller dans le répertoire personnel ($HOME)
cd -                    # retourner dans le répertoire précédent
```

**Chemin absolu** : commence toujours par `/` — indépendant de ta position.  
**Chemin relatif** : dépend de ta position actuelle.

---

## 3. Créer et supprimer

```bash
mkdir projets              # créer un dossier
mkdir -p a/b/c             # créer l'arborescence complète (-p = parents)
rmdir dossier_vide         # supprimer un dossier vide uniquement
rm fichier.txt             # supprimer un fichier
rm -r dossier/             # supprimer un dossier et tout son contenu (récursif)
rm -i fichier.txt          # demander confirmation avant suppression
```

> **Attention** : `rm` est irréversible sous Linux. Pas de corbeille.

---

## 4. Copier et déplacer

```bash
cp source.txt destination.txt    # copier un fichier
cp -r dossier/ copie/            # copier un dossier récursivement
mv ancien.txt nouveau.txt        # renommer un fichier
mv fichier.txt ~/Documents/      # déplacer un fichier
```

`mv` sert aussi bien à **renommer** qu'à **déplacer**.

---

## 5. Wildcards (jokers)

Les wildcards permettent de cibler plusieurs fichiers à la fois.

| Wildcard | Signification                       | Exemple              |
|----------|-------------------------------------|----------------------|
| `*`      | N'importe quelle séquence de chars  | `*.txt` → tous les .txt |
| `?`      | Exactement un caractère             | `fichier?.sh`        |
| `[abc]`  | Un des caractères listés            | `[abc]*.log`         |
| `[0-9]`  | Un chiffre entre 0 et 9             | `rapport[0-9].pdf`   |

```bash
ls *.sh                  # tous les fichiers .sh du dossier courant
cp *.jpg ~/Images/       # copier tous les .jpg
rm temp?.log             # supprimer temp1.log, temp2.log, etc.
```

---

## 6. Afficher le contenu d'un fichier

```bash
cat fichier.txt          # afficher tout le contenu
less fichier.txt         # affichage page par page (q pour quitter)
head -5 fichier.txt      # 5 premières lignes
tail -5 fichier.txt      # 5 dernières lignes
tail -f journal.log      # suivre un fichier en temps réel
```

---

## 7. Référence rapide

| Commande              | Action                               |
|-----------------------|--------------------------------------|
| `pwd`                 | Afficher le chemin courant           |
| `ls -lh`              | Lister avec détails                  |
| `cd <chemin>`         | Changer de répertoire                |
| `mkdir -p <chemin>`   | Créer dossiers (avec parents)        |
| `cp -r <src> <dest>`  | Copier récursivement                 |
| `mv <src> <dest>`     | Déplacer/renommer                    |
| `rm -r <dossier>`     | Supprimer récursivement              |

---

## Exercices du jour

L'exercice pratique principal crée une arborescence de fichiers fictifs et
te demande de l'organiser automatiquement par extension.

Lance : `bash exercices.sh`
