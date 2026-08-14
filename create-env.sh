#!/usr/bin/env sh
set -eu
umask 077

postgres_password="$(openssl rand -hex 32)"
encryption_key="$(openssl rand -hex 32)"

printf '%s\n' \
  'POSTGRES_DB=n8n' \
  'POSTGRES_USER=n8n' \
  "POSTGRES_PASSWORD=${postgres_password}" \
  "N8N_ENCRYPTION_KEY=${encryption_key}" \
  > /opt/n8n/.env

chmod 600 /opt/n8n/.env
