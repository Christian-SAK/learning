#!/bin/bash
# Jour 3 — Solutions commentées

WORKDIR="/tmp/bash_jour3_sol_$$"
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
# Exercice 1 — Redirection
# ─────────────────────────────────────────────
# > redirige stdout vers un fichier en l'écrasant s'il existe déjà.
cat "$LOG" > "$WORKDIR/copie.log"

# >> ajoute à la fin du fichier sans effacer le contenu existant.
echo "FIN DU LOG" >> "$WORKDIR/copie.log"

echo "Exercice 1 : copie créée, dernière ligne = $(tail -1 "$WORKDIR/copie.log")"

# ─────────────────────────────────────────────
# Exercice 2 — grep
# ─────────────────────────────────────────────
# grep -c compte directement le nombre de lignes correspondantes.
nb_erreurs=$(grep -c "ERROR" "$LOG")
nb_warn=$(grep -c "WARN" "$LOG")

# grep -v sélectionne les lignes qui NE contiennent PAS le motif.
lignes_sans_info=$(grep -cv "INFO" "$LOG")

echo "Exercice 2 : $nb_erreurs erreurs, $nb_warn avertissements, $lignes_sans_info lignes sans INFO"

# ─────────────────────────────────────────────
# Exercice 3 — cut
# ─────────────────────────────────────────────
# -d' '  : délimiteur = espace
# -f1    : extraire le 1er champ (l'adresse IP)
ips=$(cut -d' ' -f1 "$ACCES")
echo "Exercice 3 : IPs extraites"

# ─────────────────────────────────────────────
# Exercice 4 — sort + uniq
# ─────────────────────────────────────────────
# sort trie → uniq supprime les doublons consécutifs (d'où le besoin du tri d'abord)
ips_uniques=$(echo "$ips" | sort | uniq)

# uniq -c   : préfixe chaque ligne par son nombre d'occurrences
# sort -rn  : trie numériquement (-n) en ordre décroissant (-r)
# head -1   : garder seulement la première ligne (la plus fréquente)
# awk '{print $2}' : extraire le 2e champ (l'IP, sans le compteur)
ip_plus_frequente=$(echo "$ips" | sort | uniq -c | sort -rn | head -1 | awk '{print $2}')

echo "Exercice 4 : IP la plus fréquente = $ip_plus_frequente"

# ─────────────────────────────────────────────
# Exercice 5 — Pipeline complet
# ─────────────────────────────────────────────
# cut extrait la colonne 3 (niveau de log : INFO, ERROR, WARN…)
# sort trie pour regrouper les identiques
# uniq -c compte les occurrences
# sort -rn trie par fréquence décroissante
# head -1 garde le plus fréquent
niveau_dominant=$(cut -d' ' -f3 "$LOG" | sort | uniq -c | sort -rn | head -1)
echo "Exercice 5a : niveau dominant = $niveau_dominant"

# tee écrit dans le fichier ET laisse passer le flux vers la commande suivante.
# Ainsi grep envoie ses résultats à tee (qui les écrit) et wc -l les compte.
grep "ERROR" "$LOG" | tee "$WORKDIR/erreurs_extraites.log" | wc -l

rm -rf "$WORKDIR"
echo "Solutions terminées."
