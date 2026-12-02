#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$PROJECT_DIR/config/acme-config.env"

CERT_DIR="/etc/letsencrypt/live/$CERT_NAME"

CERT_ARN=$(aws ssm get-parameter \
  --name "$ACM_CERTIFICATE_PARAMETER" \
  --region "$AWS_REGION" \
  --query Parameter.Value \
  --output text 2>/dev/null || true)

if [[ -n "$CERT_ARN" ]]; then
  aws acm import-certificate \
    --certificate-arn "$CERT_ARN" \
    --certificate fileb://"$CERT_DIR/cert.pem" \
    --certificate-chain fileb://"$CERT_DIR/chain.pem" \
    --private-key fileb://"$CERT_DIR/privkey.pem" \
    --region "$AWS_REGION"
else
  CERT_ARN=$(aws acm import-certificate \
    --certificate fileb://"$CERT_DIR/cert.pem" \
    --certificate-chain fileb://"$CERT_DIR/chain.pem" \
    --private-key fileb://"$CERT_DIR/privkey.pem" \
    --region "$AWS_REGION" \
    --query CertificateArn \
    --output text)

  aws ssm put-parameter \
    --name "$ACM_CERTIFICATE_PARAMETER" \
    --type String \
    --value "$CERT_ARN" \
    --overwrite \
    --region "$AWS_REGION"
fi

echo "ACM certificate import/update completed."
echo "Certificate ARN: $CERT_ARN"
