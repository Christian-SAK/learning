# Jour 4 — Conditions & Tests

## 1. Structure if / elif / else

```bash
if [ condition ]; then
    # si vrai
elif [ autre_condition ]; then
    # si autre_condition vrai
else
    # sinon
fi
```

Exemple concret :
```bash
age=20
if [ $age -ge 18 ]; then
    echo "Majeur"
else
    echo "Mineur"
fi
```

---

## 2. [ ] vs [[ ]]

Préfère toujours `[[ ]]` (double crochets) : plus robuste, moins de surprises.

| `[ ]` (POSIX)         | `[[ ]]` (Bash)                  |
|-----------------------|---------------------------------|
| Plus portable         | Plus puissant, plus sûr         |
| Pas de `&&` ni `||` à l'intérieur | Supporte `&&`, `||`, `=~` |
| Risque si variable vide | Sécurisé même si vide        |

```bash
# [ ] peut planter si $nom est vide
if [ $nom = "Alice" ]; then ...   # risqué

# [[ ]] gère correctement
if [[ $nom == "Alice" ]]; then ... # safe
```

---

## 3. Tests sur les chaînes

```bash
[[ $str == "valeur" ]]      # égalité exacte
[[ $str != "valeur" ]]      # différent
[[ $str == *"sous"* ]]      # contient "sous" (wildcard)
[[ $str =~ ^[0-9]+$ ]]      # correspond à une regex
[[ -z $str ]]               # chaîne vide (zero length)
[[ -n $str ]]               # chaîne non-vide (non-zero length)
```

---

## 4. Tests numériques

| Opérateur | Signification        |
|-----------|----------------------|
| `-eq`     | égal                 |
| `-ne`     | différent            |
| `-lt`     | inférieur strict     |
| `-le`     | inférieur ou égal    |
| `-gt`     | supérieur strict     |
| `-ge`     | supérieur ou égal    |

```bash
if [[ $score -ge 10 ]]; then
    echo "Admis"
fi
```

---

## 5. Tests sur les fichiers

```bash
[[ -f $chemin ]]    # c'est un fichier régulier (et il existe)
[[ -d $chemin ]]    # c'est un répertoire
[[ -e $chemin ]]    # le chemin existe (fichier ou dossier)
[[ -r $chemin ]]    # le fichier est lisible
[[ -w $chemin ]]    # le fichier est modifiable
[[ -x $chemin ]]    # le fichier est exécutable
[[ -s $chemin ]]    # le fichier est non-vide (size > 0)
[[ ! -f $chemin ]]  # le fichier N'existe PAS (! = négation)
```

---

## 6. Opérateurs logiques

```bash
# Dans [[ ]]
[[ $a -gt 0 && $b -gt 0 ]]     # ET logique
[[ $a -gt 0 || $b -gt 0 ]]     # OU logique

# En dehors de [[ ]]
commande1 && commande2          # exécute commande2 seulement si commande1 réussit
commande1 || commande2          # exécute commande2 seulement si commande1 échoue
```

---

## 7. case — alternative au if/elif en chaîne

```bash
read -p "Choix (oui/non/autre) : " reponse
case $reponse in
    oui|o|yes|y)
        echo "Vous avez dit oui"
        ;;
    non|n|no)
        echo "Vous avez dit non"
        ;;
    *)
        echo "Réponse non reconnue"
        ;;
esac
```

---

## 8. Code de retour $?

Chaque commande retourne un code : **0 = succès**, **non-zéro = échec**.

```bash
ls /inexistant
echo $?        # affiche 2 (erreur)

ls /tmp
echo $?        # affiche 0 (succès)

# Utilisation pratique
if grep -q "motif" fichier.txt; then
    echo "Motif trouvé"
fi
```

---

## Exercices du jour

Tu vas écrire un script de vérification d'environnement qui teste
l'existence de fichiers, des variables, et des permissions.

Lance : `bash exercices.sh`
