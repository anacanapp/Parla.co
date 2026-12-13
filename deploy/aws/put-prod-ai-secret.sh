#!/usr/bin/env bash
# Stores the Anacan AI gateway key (AI coach, "Sənə özəl") in AWS Secrets
# Manager. Run it in CloudShell; the key is typed at a hidden prompt, so
# it is never shown, saved in the shell history or sent in chat. Use a key
# made for Parla only (key.ps1 new parla-server), never the admin key.
#
# Usage: deploy/aws/put-prod-ai-secret.sh          (first time)
#        deploy/aws/put-prod-ai-secret.sh --rotate (replace the key)
set -euo pipefail

secret=parla-prod/ai
region=eu-central-1

# Terraform creates the secret with the placeholder "unset"; anything else
# is a stored key. The value is compared here and never printed.
current=$(aws secretsmanager get-secret-value --secret-id "$secret" \
  --region "$region" --query SecretString --output text 2>/dev/null || true)
if [[ "${1:-}" != "--rotate" && -n "$current" && "$current" != "unset" ]]; then
  unset current
  echo "$secret already has a key; use --rotate to replace it." >&2
  exit 1
fi
unset current

read -r -s -p "Anacan AI key for Parla: " key
echo
[[ "$key" =~ ^sk-[A-Za-z0-9-]{20,}$ ]] || { echo "That does not look like a key." >&2; exit 1; }

aws secretsmanager put-secret-value --secret-id "$secret" --region "$region" \
  --secret-string "$key" >/dev/null
unset key
# The server reads the key when it starts: restart it so it picks it up.
aws ecs update-service --cluster parla-prod --service parla-prod-server \
  --region "$region" --force-new-deployment >/dev/null
echo "stored $secret; the server restarts with it in a few minutes."
