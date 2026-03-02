# Jour 7 — Projet intégrateur

## Récapitulatif de la semaine

Avant d'attaquer le projet, voici une synthèse des concepts clés :

| Jour | Concept          | À retenir                                          |
|------|------------------|----------------------------------------------------|
| 1    | Variables / I/O  | `$var`, `"$var"`, `read -p`, guillemets            |
| 2    | Fichiers         | `cp`, `mv`, `rm -r`, wildcards, `mkdir -p`         |
| 3    | Flux             | `>`, `>>`, `|`, `grep`, `cut`, `sort`, `uniq`      |
| 4    | Conditions       | `[[ ]]`, `-f`, `-d`, `-z`, `&&`, `case`            |
| 5    | Boucles          | `for`, `while`, `break`, `continue`, tableaux      |
| 6    | Fonctions        | `local`, `$@`, `$#`, `echo` + `$()`, `exit`       |

---

## Le projet : sauvegardeur automatisé (`backup.sh`)

Tu vas écrire un script complet qui :

1. **Prend des arguments** en ligne de commande
2. **Valide** les entrées (source existe ? destination accessible ?)
3. **Crée une sauvegarde horodatée** du dossier source
4. **Journalise** chaque opération dans un fichier `.log`
5. **Nettoie** les anciennes sauvegardes (garde les N plus récentes)
6. **Affiche** un rapport final

### Interface cible

```bash
./backup.sh --source /chemin/source --dest /chemin/dest [--keep 5]
```

### Comportement attendu

```
[2024-01-15 10:30:00] Démarrage de la sauvegarde
[2024-01-15 10:30:00] Source : /home/alice/projets (15 fichiers)
[2024-01-15 10:30:00] Destination : /backup/projets_20240115_103000
[2024-01-15 10:30:01] Copie terminée : 15 fichiers
[2024-01-15 10:30:01] Nettoyage : 2 ancienne(s) sauvegarde(s) supprimée(s)
[2024-01-15 10:30:01] Sauvegarde réussie.
```

---

## Architecture du script

```
backup.sh
│
├── Fonctions utilitaires
│   ├── log()          — horodater et écrire dans le log + écran
│   ├── erreur()       — log en mode erreur + exit 1
│   └── usage()        — afficher l'aide
│
├── Fonctions métier
│   ├── valider_args()    — vérifier source et destination
│   ├── creer_sauvegarde() — copier les fichiers
│   └── nettoyer_ancien() — supprimer les vieilles sauvegardes
│
└── Main
    ├── Parser les arguments ($@)
    ├── Appeler valider_args
    ├── Appeler creer_sauvegarde
    ├── Appeler nettoyer_ancien
    └── Afficher le rapport
```

---

## Concepts clés utilisés

### Horodatage
```bash
timestamp=$(date '+%Y%m%d_%H%M%S')   # ex : 20240115_103000
date '+%Y-%m-%d %H:%M:%S'             # ex : 2024-01-15 10:30:00
```

### Parser des arguments nommés
```bash
while [[ $# -gt 0 ]]; do
    case "$1" in
        --source) SOURCE="$2"; shift 2 ;;
        --dest)   DEST="$2";   shift 2 ;;
        --keep)   KEEP="$2";   shift 2 ;;
        *) echo "Option inconnue : $1"; exit 1 ;;
    esac
done
```

`shift N` décale les arguments : après `shift 2`, `$1` devient ce qui était `$3`.

### Compter et trier les sauvegardes
```bash
# Lister les dossiers de sauvegarde, triés du plus ancien au plus récent
ls -dt /backup/projets_*/ 2>/dev/null

# Garder seulement les N plus récents (supprimer les autres)
nb_sauvegardes=$(ls -d /backup/projets_*/ 2>/dev/null | wc -l)
if [[ $nb_sauvegardes -gt $KEEP ]]; then
    # supprimer les plus anciens
    ls -dt /backup/projets_*/ | tail -n +$((KEEP+1)) | xargs rm -rf
fi
```

### Compter les fichiers copiés
```bash
nb_fichiers=$(find "$source" -type f | wc -l)
```

---

## Instructions du projet

Le fichier `backup.sh` est fourni avec des `# TODO:` à compléter.
Chaque section est clairement délimitée.

Commence par lire tout le fichier avant d'écrire une seule ligne.
Lance les tests avec : `bash tester_backup.sh`

Bonne chance !
