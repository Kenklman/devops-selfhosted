#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="/home/elian/devops-selfhosted"
BACKUP_ROOT="/home/elian/backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
WORK_DIR="${BACKUP_ROOT}/tmp_${TIMESTAMP}"
ARCHIVE="${BACKUP_ROOT}/backup_${TIMESTAMP}.tar.gz"

mkdir -p "${WORK_DIR}"

# 1. Consistente MariaDB dump van FreshRSS
DB_ROOT_PW=$(cat "${PROJECT_DIR}/secrets/db_root_password.txt")
docker exec freshrss-db mariadb-dump -u root -p"${DB_ROOT_PW}" freshrss > "${WORK_DIR}/freshrss_db.sql"

# 2. Persistente Docker volumes veiligstellen
for VOL in freshrss-data freshrss-extensions todo-data uptime-kuma-data; do
  docker run --rm \
    -v "devops-selfhosted_${VOL}:/source:ro" \
    -v "${WORK_DIR}:/backup" \
    alpine:3.20 tar czf "/backup/${VOL}.tar.gz" -C /source .
done

# 3. Configuratie, secrets en .env meenemen
tar czf "${WORK_DIR}/config_and_secrets.tar.gz" \
  -C "${PROJECT_DIR}" docker-compose.yml .env secrets

# 4. Bundelen in 1 tijdgestempeld archief en tijdelijke map opruimen
tar czf "${ARCHIVE}" -C "${WORK_DIR}" .
rm -rf "${WORK_DIR}"
chmod 600 "${ARCHIVE}"

# 5. Retentie: verwijder backups ouder dan 7 dagen
find "${BACKUP_ROOT}" -name "backup_*.tar.gz" -mtime +7 -delete

echo "[OK] Backup voltooid: ${ARCHIVE} ($(du -h "${ARCHIVE}" | cut -f1))"
