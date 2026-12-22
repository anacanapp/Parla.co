#!/usr/bin/env bash
# Stores the Google and Apple sign-in settings in AWS Secrets Manager
# (parla-prod/sign-in, read by the server as SERVERPOD_PASSWORD_socialSignIn).
# Run it in CloudShell after uploading two files there (Actions → Upload):
#
#   - client_secret_….json: the Google Cloud "Web application" OAuth client,
#     downloaded from Google Cloud Console → Credentials;
#   - AuthKey_….p8: the Sign in with Apple key from Apple Developer → Keys.
#
# The files are read here and never printed; delete them from CloudShell
# afterwards (the script offers to). Either part may be left out: press
# Enter at its prompt and that sign-in stays off.
#
# Usage: deploy/aws/put-prod-sign-in-secret.sh          (first time)
#        deploy/aws/put-prod-sign-in-secret.sh --rotate (replace it)
set -euo pipefail

secret=parla-prod/sign-in
region=eu-central-1

current=$(aws secretsmanager get-secret-value --secret-id "$secret" \
  --region "$region" --query SecretString --output text 2>/dev/null || true)
if [[ "${1:-}" != "--rotate" && -n "$current" && "$current" != "unset" ]]; then
  unset current
  echo "$secret already has settings; use --rotate to replace them." >&2
  exit 1
fi
unset current

read -r -p "Google web client JSON file (Enter to skip Google): " google_file
read -r -p "Apple .p8 key file (Enter to skip Apple): " apple_file

google='null'
if [[ -n "$google_file" ]]; then
  [[ -f "$google_file" ]] || { echo "No file $google_file" >&2; exit 1; }
  google=$(jq -c 'if .web.client_id and .web.client_secret then
      {web: {client_id: .web.client_id, client_secret: .web.client_secret,
             redirect_uris: (.web.redirect_uris // [])}}
    else error("not a Web application client") end' "$google_file") || {
    echo "That file is not a Google Web application client." >&2
    exit 1
  }
fi

apple='null'
if [[ -n "$apple_file" ]]; then
  [[ -f "$apple_file" ]] || { echo "No file $apple_file" >&2; exit 1; }
  grep -q "BEGIN PRIVATE KEY" "$apple_file" || {
    echo "That file is not a .p8 key." >&2
    exit 1
  }
  # Not secret: the team id (10 characters, top right in Apple Developer)
  # and the key id (shown next to the key).
  read -r -p "Apple Team ID: " team_id
  read -r -p "Apple Key ID: " key_id
  [[ "$team_id" =~ ^[A-Z0-9]{10}$ && "$key_id" =~ ^[A-Z0-9]{10}$ ]] || {
    echo "Team ID and Key ID are 10 letters or digits." >&2
    exit 1
  }
  apple=$(jq -cn --rawfile key "$apple_file" --arg team "$team_id" \
    --arg kid "$key_id" \
    '{bundleId: "com.atlasoon.parla", teamId: $team, keyId: $kid, key: $key}')
fi

if [[ "$google" == 'null' && "$apple" == 'null' ]]; then
  echo "Nothing to store." >&2
  exit 1
fi

value=$(jq -cn --argjson g "$google" --argjson a "$apple" \
  '{} + (if $g then {google: $g} else {} end) + (if $a then {apple: $a} else {} end)')
unset google apple
aws secretsmanager put-secret-value --secret-id "$secret" --region "$region" \
  --secret-string "$value" >/dev/null
unset value

# The server reads it when it starts.
aws ecs update-service --cluster parla-prod --service parla-prod-server \
  --region "$region" --force-new-deployment >/dev/null
echo "stored $secret; the server restarts with it in a few minutes."

read -r -p "Delete the uploaded files from CloudShell now? [y/N] " wipe
if [[ "$wipe" == "y" || "$wipe" == "Y" ]]; then
  for f in "$google_file" "$apple_file"; do
    [[ -n "$f" && -f "$f" ]] && shred -u "$f" 2>/dev/null || rm -f "$f"
  done
  echo "deleted."
fi
