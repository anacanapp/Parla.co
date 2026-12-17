#!/usr/bin/env bash
# Stores the partner feed address (Trendyol through AWIN, "Sənə özəl"
# products) in AWS Secrets Manager. Run it in CloudShell; the address
# holds the AWIN feed key, so it is typed at a hidden prompt and never
# shown, saved in the shell history or sent in chat.
#
# Usage: deploy/aws/put-prod-partner-feed-secret.sh          (first time)
#        deploy/aws/put-prod-partner-feed-secret.sh --rotate (replace it)
set -euo pipefail

secret=parla-prod/partner-feed
region=eu-central-1

# Terraform creates the secret with the placeholder "unset"; anything else
# is a stored address. The value is compared here and never printed.
current=$(aws secretsmanager get-secret-value --secret-id "$secret" \
  --region "$region" --query SecretString --output text 2>/dev/null || true)
if [[ "${1:-}" != "--rotate" && -n "$current" && "$current" != "unset" ]]; then
  unset current
  echo "$secret already has an address; use --rotate to replace it." >&2
  exit 1
fi
unset current

read -r -s -p "Trendyol feed address from AWIN (https://...): " url
echo
[[ "$url" =~ ^https://[A-Za-z0-9.-]+/[^[:space:]]*$ ]] || {
  unset url
  echo "That does not look like an https address." >&2
  exit 1
}

aws secretsmanager put-secret-value --secret-id "$secret" --region "$region" \
  --secret-string "$url" >/dev/null
unset url
# The server reads it when it starts: restart it so it picks it up. The
# first import runs 10 minutes after the start, then once a day.
aws ecs update-service --cluster parla-prod --service parla-prod-server \
  --region "$region" --force-new-deployment >/dev/null
echo "stored $secret; the server restarts with it in a few minutes."
