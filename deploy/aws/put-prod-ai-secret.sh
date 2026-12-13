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

if [[ "${1:-}" != "--rotate" ]] && aws secretsmanager get-secret-value \
  --secret-id "$secret" --region "$region" --query VersionId \
  --output text >/dev/null 2>&1; then
  echo "$secret already has a value; use --rotate to replace it." >&2
  exit 1
fi

read -r -s -p "Anacan AI key for Parla: " key
echo
[[ "$key" =~ ^sk-[A-Za-z0-9-]{20,}$ ]] || { echo "That does not look like a key." >&2; exit 1; }

aws secretsmanager put-secret-value --secret-id "$secret" --region "$region" \
  --secret-string "$key" >/dev/null
unset key
echo "stored $secret. Set enable_ai = true and apply, or restart the service after --rotate."
