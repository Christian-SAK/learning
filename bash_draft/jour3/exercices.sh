#!/bin/bash
# Jour 3 — Exercices : flux & redirections
# Exécute ce fichier avec : bash exercices.sh

TESTS_REUSSIS=0
TESTS_ECHOUES=0

assert_eq() {
    local description="$1"
    local attendu="$2"
    local obtenu="$3"
    if [[ "$obtenu" == "$attendu" ]]; then
        echo "  [OK] $description"
        ((TESTS_REUSSIS++))
    else
        echo "  [ECHEC] $description"
        echo "         Attendu : '$attendu'"
        echo "         Obtenu  : '$obtenu'"
        ((TESTS_ECHOUES++))
    fi
}

assert_true() {
    local description="$1"
    local condition="$2"
    if eval "$condition"; then
        echo "  [OK] $description"
        ((TESTS_REUSSIS++))
    else
        echo "  [ECHEC] $description"
        ((TESTS_ECHOUES++))
    fi
}

# ─── Préparation du fichier de logs ───────────────────────────────────────────
WORKDIR="/tmp/bash_jour3_$$"
mkdir -p "$WORKDIR"

cat > "$WORKDIR/app.log" << 'EOF'
2024-01-15 08:01:23 INFO  Démarrage du serveur
2024-01-15 08:01:24 INFO  Connexion base de données OK
2024-01-15 08:05:11 ERROR Timeout connexion API externe
2024-01-15 08:07:44 WARN  Mémoire > 80%
2024-01-15 08:10:02 ERROR Fichier introuvable : config.json
2024-01-15 08:10:03 ERROR Arrêt du service de configuration
2024-01-15 08:15:00 INFO  Requête GET /api/users 200
2024-01-15 08:15:01 INFO  Requête GET /api/products 200
2024-01-15 08:16:30 WARN  Tentative de connexion échouée (user: admin)
2024-01-15 08:17:00 ERROR Permission refusée : /var/data/secret.db
2024-01-15 08:20:00 INFO  Requête POST /api/orders 201
2024-01-15 08:25:00 WARN  Tentative de connexion échouée (user: root)
2024-01-15 08:30:00 INFO  Sauvegarde automatique déclenchée
2024-01-15 08:30:05 ERROR Sauvegarde échouée : espace disque insuffisant
2024-01-15 08:35:00 INFO  Redémarrage planifié
EOF

cat > "$WORKDIR/acces.log" << 'EOF'
192.168.1.10 GET /index.html 200
10.0.0.5 GET /api/users 200
192.168.1.10 POST /login 401
10.0.0.5 GET /api/products 200
172.16.0.3 GET /admin 403
192.168.1.10 GET /dashboard 200
10.0.0.5 POST /api/orders 201
172.16.0.3 GET /admin 403
192.168.1.10 GET /api/users 200
10.0.0.5 GET /index.html 200
172.16.0.3 DELETE /api/users 403
192.168.1.10 GET /api/products 200
EOF

LOG="$WORKDIR/app.log"
ACCES="$WORKDIR/acces.log"

# ─────────────────────────────────────────────
# Exercice 1 — Redirection vers un fichier
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 1 : Redirection > et >> ==="

# TODO: Redirige le contenu de $LOG vers $WORKDIR/copie.log
#       (utilise > , pas cp)


# TODO: Ajoute la ligne "FIN DU LOG" à la fin de $WORKDIR/copie.log
#       (utilise >>)


assert_true "copie.log existe" "[ -f '$WORKDIR/copie.log' ]"
derniere_ligne=$(tail -1 "$WORKDIR/copie.log")
assert_eq "Dernière ligne = 'FIN DU LOG'" "FIN DU LOG" "$derniere_ligne"

# ─────────────────────────────────────────────
# Exercice 2 — grep
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 2 : grep ==="

# TODO: Compte le nombre de lignes ERROR dans $LOG
#       Stocke le résultat dans la variable 'nb_erreurs'


assert_eq "Il y a 5 lignes ERROR" "5" "$nb_erreurs"

# TODO: Stocke dans 'nb_warn' le nombre de lignes WARN


assert_eq "Il y a 3 lignes WARN" "3" "$nb_warn"

# TODO: Stocke dans 'lignes_sans_info' le nombre de lignes qui ne contiennent PAS "INFO"
#       (Indice : grep -v)


assert_eq "Il y a 8 lignes sans INFO" "8" "$lignes_sans_info"

# ─────────────────────────────────────────────
# Exercice 3 — cut
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 3 : cut ==="

# Le fichier acces.log a le format : IP METHODE CHEMIN CODE
# Chaque champ est séparé par un espace.

# TODO: Stocke dans 'ips' la liste des adresses IP (colonne 1) du fichier $ACCES
#       Utilise cut avec le bon délimiteur et le bon numéro de champ


nb_ips=$(echo "$ips" | wc -l | tr -d ' ')
assert_eq "12 lignes d'IP extraites" "12" "$nb_ips"

# ─────────────────────────────────────────────
# Exercice 4 — sort + uniq
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 4 : sort + uniq ==="

# TODO: En utilisant la variable $ips, trie les IP et supprime les doublons.
#       Stocke le résultat dans 'ips_uniques'


nb_ips_uniques=$(echo "$ips_uniques" | wc -l | tr -d ' ')
assert_eq "3 IP uniques" "3" "$nb_ips_uniques"

# TODO: Stocke dans 'ip_plus_frequente' l'IP qui apparaît le plus souvent
#       (Indice : sort | uniq -c | sort -rn | head -1 | awk '{print $2}')


assert_eq "L'IP la plus fréquente est 192.168.1.10" "192.168.1.10" "$ip_plus_frequente"

# ─────────────────────────────────────────────
# Exercice 5 — Pipeline complet : rapport de logs
# ─────────────────────────────────────────────
echo ""
echo "=== Exercice 5 : Pipeline complet ==="

# TODO: En une seule pipeline, extrais les niveaux de log (colonne 3) de $LOG,
#       trie-les, compte les occurrences de chaque niveau avec uniq -c,
#       puis trie par fréquence décroissante.
#       Stocke la ligne du niveau le plus fréquent dans 'niveau_dominant'
#       (Indice : cut -d' ' -f3 ... | sort | uniq -c | sort -rn | head -1)


assert_contains() {
    local description="$1"
    local motif="$2"
    local texte="$3"
    if [[ "$texte" == *"$motif"* ]]; then
        echo "  [OK] $description"
        ((TESTS_REUSSIS++))
    else
        echo "  [ECHEC] $description"
        echo "         Texte '$texte' ne contient pas '$motif'"
        ((TESTS_ECHOUES++))
    fi
}

assert_contains "Le niveau dominant contient 'INFO'" "INFO" "$niveau_dominant"

# TODO: Écris les 5 lignes ERROR de $LOG dans $WORKDIR/erreurs_extraites.log
#       ET affiche en même temps leur nombre dans le terminal.
#       (Indice : grep ... | tee fichier | wc -l)


assert_true "erreurs_extraites.log existe" "[ -f '$WORKDIR/erreurs_extraites.log' ]"
nb_lignes=$(wc -l < "$WORKDIR/erreurs_extraites.log")
assert_eq "erreurs_extraites.log contient 5 lignes" "5" "$nb_lignes"

# ─────────────────────────────────────────────
# Nettoyage et bilan
# ─────────────────────────────────────────────
rm -rf "$WORKDIR"

echo ""
echo "════════════════════════════════"
echo " Résultats : $TESTS_REUSSIS OK  /  $TESTS_ECHOUES échoués"
echo "════════════════════════════════"
if [[ $TESTS_ECHOUES -eq 0 ]]; then
    echo " Félicitations ! Tous les tests passent."
else
    echo " Relis cours.md et corrige les TODO."
fi
echo ""
