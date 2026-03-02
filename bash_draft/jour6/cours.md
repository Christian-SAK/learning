# Jour 6 — Fonctions & Arguments

## 1. Déclarer une fonction

```bash
# Syntaxe 1 (recommandée)
ma_fonction() {
    echo "Bonjour depuis la fonction"
}

# Syntaxe 2 (équivalente)
function ma_fonction {
    echo "Bonjour depuis la fonction"
}

# Appel
ma_fonction
```

---

## 2. Arguments de fonction

À l'intérieur d'une fonction, les arguments sont accessibles via `$1`, `$2`, etc.

```bash
saluer() {
    local prenom="$1"
    local ville="$2"
    echo "Bonjour $prenom, tu viens de $ville !"
}

saluer "Alice" "Paris"
# → Bonjour Alice, tu viens de Paris !
```

---

## 3. Variables locales

Sans `local`, une variable définie dans une fonction est **globale** — elle peut
polluer le reste du script.

```bash
compteur=10

incrementer() {
    local compteur=0    # local : n'affecte pas le compteur global
    (( compteur++ ))
    echo "Local : $compteur"
}

incrementer
echo "Global : $compteur"    # affiche toujours 10
```

---

## 4. Valeur de retour

En bash, `return` renvoie un **code de sortie (0-255)**, pas une valeur.
Pour retourner une valeur, on utilise `echo` + capture avec `$()`.

```bash
carre() {
    local n="$1"
    echo $(( n * n ))
}

resultat=$(carre 7)
echo "7² = $resultat"    # → 7² = 49
```

`return` pour signaler succès/échec :
```bash
est_pair() {
    (( $1 % 2 == 0 ))    # retourne 0 (vrai) si pair, 1 (faux) sinon
}

if est_pair 4; then
    echo "4 est pair"
fi
```

---

## 5. Arguments du script ($1, $@, $#)

Quand on appelle un script en ligne de commande :

```bash
./mon_script.sh arg1 arg2 arg3
```

| Variable | Valeur                              |
|----------|-------------------------------------|
| `$0`     | Nom du script                       |
| `$1`     | Premier argument (`arg1`)           |
| `$2`     | Deuxième argument (`arg2`)          |
| `$@`     | Tous les arguments (liste)          |
| `$*`     | Tous les arguments (chaîne unique)  |
| `$#`     | Nombre d'arguments                  |
| `$?`     | Code de retour de la dernière commande |

---

## 6. Vérifier les arguments

```bash
#!/bin/bash
if [[ $# -ne 2 ]]; then
    echo "Usage : $0 <source> <destination>"
    exit 1
fi

source="$1"
destination="$2"
```

---

## 7. Construire une mini-CLI avec sous-commandes

```bash
#!/bin/bash

cmd_aide() {
    echo "Commandes disponibles : bonjour, aurevoir, aide"
}

cmd_bonjour() {
    echo "Bonjour, $1 !"
}

# $1 est la sous-commande, les arguments suivants ($2…) lui sont passés
case "$1" in
    bonjour)   cmd_bonjour "$2"  ;;
    aide)      cmd_aide          ;;
    *)
        echo "Commande inconnue : $1"
        cmd_aide
        exit 1
        ;;
esac
```

---

## 8. exit — terminer un script

```bash
exit 0      # succès
exit 1      # erreur générique
exit 2      # mauvaise utilisation (argument manquant, etc.)
```

La convention UNIX : **0 = succès**, **non-zéro = erreur**.

---

## Exercices du jour

Tu vas construire un outil en ligne de commande (`notes.sh`) avec
plusieurs sous-commandes (ajouter, lister, chercher, supprimer).

Lance : `bash exercices.sh`
