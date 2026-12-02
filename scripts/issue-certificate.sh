#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$PROJECT_DIR/config/acme-config.env"

SECRET_JSON=$(aws secretsmanager get-secret-value \
  --secret-id "$EAB_SECRET_NAME" \
  --region "$AWS_REGION" \
  --query SecretString \
  --output text)

EAB_KID=$(echo "$SECRET_JSON" | jq -r '.acme_eab_kid')
EAB_HMAC=$(echo "$SECRET_JSON" | jq -r '.acme_eab_hmac')

unset SECRET_JSON

if [[ -z "$EAB_KID" || -z "$EAB_HMAC" ]]; then
  echo "ERROR: EAB credentials are missing."
  exit 1
fi

sudo --preserve-env=AWS_REGION,EMAIL,DOMAIN,EAB_KID,EAB_HMAC,CERT_NAME,ACME_DIRECTORY \
  /opt/certbot-venv/bin/certbot certonly \
  --server "$ACME_DIRECTORY" \
  --dns-route53 \
  --non-interactive \
  --agree-tos \
  --email "$EMAIL" \
  --eab-kid "$EAB_KID" \
  --eab-hmac-key "$EAB_HMAC" \
  --cert-name "$CERT_NAME" \
  -d "$DOMAIN"

unset EAB_KID EAB_HMAC
