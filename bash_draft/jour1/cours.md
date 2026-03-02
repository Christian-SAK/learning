# Jour 1 — L'environnement Bash

## 1. Shell vs Terminal

Le **terminal** est la fenêtre graphique. Le **shell** est le programme qui interprète
tes commandes. Bash (_Bourne Again SHell_) est le shell le plus répandu sous Linux.

Vérifie ta version :
```bash
bash --version
echo $SHELL
```

---

## 2. Ton premier script : le shebang

Un script bash est un fichier texte qui commence par `#!/bin/bash` (le _shebang_).
Il indique au système quel interpréteur utiliser.

```bash
#!/bin/bash
echo "Bonjour le monde !"
```

Pour l'exécuter :
```bash
chmod +x mon_script.sh   # rendre le fichier exécutable
./mon_script.sh           # l'exécuter
```

---

## 3. Variables

Une variable se définit sans espace autour du `=`, et se lit avec `$`.

```bash
prenom="Alice"
age=30
echo "Je m'appelle $prenom et j'ai $age ans."
```

Règles importantes :
- Pas d'espace : `nom="Alice"` ✓ — `nom = "Alice"` ✗
- Toujours mettre les variables entre guillemets : `"$prenom"` (protection contre les espaces)

---

## 4. echo — afficher du texte

```bash
echo "Texte simple"
echo "Valeur : $ma_variable"
echo -n "Sans retour à la ligne"   # -n supprime le \n final
echo -e "Ligne1\nLigne2"           # -e interprète les séquences d'échappement
```

---

## 5. read — lire une saisie utilisateur

```bash
echo "Quel est ton prénom ?"
read prenom
echo "Bonjour, $prenom !"

# En une seule ligne avec -p (prompt)
read -p "Ton âge : " age
echo "Tu as $age ans."

# Cacher la saisie (mots de passe) avec -s
read -s -p "Mot de passe : " mdp
```

---

## 6. Guillemets : simples vs doubles

| Syntaxe       | Variables interprétées ? | Exemple                   | Résultat         |
|---------------|--------------------------|---------------------------|------------------|
| `"double"`    | Oui                      | `echo "Bonjour $USER"`    | `Bonjour alice`  |
| `'simple'`    | Non                      | `echo 'Bonjour $USER'`    | `Bonjour $USER`  |

```bash
nom="monde"
echo "Bonjour $nom"   # → Bonjour monde
echo 'Bonjour $nom'   # → Bonjour $nom
```

---

## 7. Variables spéciales utiles

| Variable  | Signification                        |
|-----------|--------------------------------------|
| `$USER`   | Nom de l'utilisateur courant         |
| `$HOME`   | Répertoire personnel                 |
| `$PWD`    | Répertoire de travail actuel         |
| `$RANDOM` | Nombre aléatoire entre 0 et 32767   |
| `$$`      | PID du processus bash actuel         |

---

## Exercices du jour

Va dans `exercices.sh` et complète les `# TODO:`.
Lance ensuite : `bash exercices.sh`
