#!/bin/bash
# Jour 1 — Solutions commentées
# N'ouvre ce fichier qu'après avoir essayé les exercices toi-même !

# ─────────────────────────────────────────────
# Exercice 1 — Déclarer des variables
# ─────────────────────────────────────────────
# Pas d'espace autour du = , la valeur string entre guillemets doubles.
ville="Paris"
population=2161000

echo "Exercice 1 : ville=$ville, population=$population"

# ─────────────────────────────────────────────
# Exercice 2 — echo et interpolation
# ─────────────────────────────────────────────
# Les guillemets doubles permettent d'insérer les variables directement dans la chaîne.
message="La ville de $ville a une population de $population habitants."
echo "Exercice 2 : $message"

# ─────────────────────────────────────────────
# Exercice 3 — Guillemets simples vs doubles
# ─────────────────────────────────────────────
animal="chat"

# $(...) exécute une commande et capture sa sortie dans une variable.
avec_double=$(echo "Mon animal : $animal")   # la variable $animal est substituée
avec_simple=$(echo 'Mon animal : $animal')   # les guillemets simples bloquent la substitution

echo "Exercice 3a (double) : $avec_double"
echo "Exercice 3b (simple) : $avec_simple"

# ─────────────────────────────────────────────
# Exercice 4 — Variables de l'environnement
# ─────────────────────────────────────────────
# $USER et $HOME sont des variables d'environnement définies automatiquement par bash.
utilisateur=$USER
repertoire=$HOME

echo "Exercice 4 : utilisateur=$utilisateur, home=$repertoire"

# ─────────────────────────────────────────────
# Exercice 5 — Script interactif
# ─────────────────────────────────────────────
# read -p affiche un message (prompt) avant de lire la saisie.
# On stocke la saisie dans la variable indiquée après le prompt.
echo ""
read -p "Ton prénom : " prenom
read -p "Ton pays : " pays
echo "Bienvenue $prenom depuis $pays !"
