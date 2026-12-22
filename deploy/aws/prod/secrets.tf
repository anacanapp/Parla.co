# The server's own secrets (keys, peppers, SMTP) as one JSON secret. Only
# the empty secret is created here; deploy/aws/put-prod-secrets.sh fills
# it once, so the values never pass through Terraform or its state.

resource "aws_secretsmanager_secret" "app" {
  name                    = "${var.name}/app"
  description             = "Parla server secrets (SERVERPOD_PASSWORD_*)"
  kms_key_id              = aws_kms_key.main.arn
  recovery_window_in_days = 7
}

locals {
  # Keys of the JSON secret, each passed as SERVERPOD_PASSWORD_<key>.
  app_secret_keys = [
    "serviceSecret",
    "emailSecretHashPepper",
    "jwtHmacSha512PrivateKey",
    "jwtRefreshTokenHashPepper",
    "healthKek",
    "pseudonymPepper",
    "smtpHost",
    "smtpPort",
    "smtpUser",
    "smtpPassword",
    "smtpFrom",
  ]
}

# Push notifications (admin phase D3): the Firebase service account JSON.
# Created empty; deploy/aws/put-prod-fcm-secret.sh stores it once. The
# server reads it only when var.enable_push is true, so the task keeps
# starting while the secret is still empty.
resource "aws_secretsmanager_secret" "fcm" {
  name                    = "${var.name}/fcm"
  description             = "Firebase service account for push (SERVERPOD_PASSWORD_fcmServiceAccount)"
  kms_key_id              = aws_kms_key.main.arn
  recovery_window_in_days = 7
}

# In-app Shop sales (phase 2): Epoint's merchant keys as one JSON secret
# {"publicKey": "...", "privateKey": "..."}. Created empty;
# deploy/aws/put-prod-epoint-secret.sh stores it once, so the keys never
# pass through Terraform or its state. The server reads it only when
# var.enable_shop_payments is true.
resource "aws_secretsmanager_secret" "epoint" {
  name                    = "${var.name}/epoint"
  description             = "Epoint merchant keys (SERVERPOD_PASSWORD_epointPublicKey, epointPrivateKey)"
  kms_key_id              = aws_kms_key.main.arn
  recovery_window_in_days = 7
}

# The Anacan AI gateway key for the AI coach and "Sənə özəl". Created
# empty; deploy/aws/put-prod-ai-secret.sh stores it once, so the key never
# passes through Terraform or its state. The server reads it only when
# var.enable_ai is true.
resource "aws_secretsmanager_secret" "ai" {
  name                    = "${var.name}/ai"
  description             = "Anacan AI gateway key (SERVERPOD_PASSWORD_anacanAiKey)"
  kms_key_id              = aws_kms_key.main.arn
  recovery_window_in_days = 7
}

# A placeholder, so the task can start before the real key is stored. Not
# a secret; the server treats "unset" as no key. Terraform never touches
# the value again (the script replaces it).
resource "aws_secretsmanager_secret_version" "ai_placeholder" {
  secret_id     = aws_secretsmanager_secret.ai.id
  secret_string = "unset"

  lifecycle {
    ignore_changes = [secret_string]
  }
}

# The partner product feed's address (Trendyol through AWIN; the URL holds
# the publisher's feed key). Created with the placeholder "unset", which
# the server treats as no feed; deploy/aws/put-prod-partner-feed-secret.sh
# stores the real address once, so it never passes through Terraform or
# its state. The server reads it only when var.enable_partner_feed is true.
resource "aws_secretsmanager_secret" "partner_feed" {
  name                    = "${var.name}/partner-feed"
  description             = "Partner feed address (SERVERPOD_PASSWORD_partnerFeedTrendyol)"
  kms_key_id              = aws_kms_key.main.arn
  recovery_window_in_days = 7
}

resource "aws_secretsmanager_secret_version" "partner_feed_placeholder" {
  secret_id     = aws_secretsmanager_secret.partner_feed.id
  secret_string = "unset"

  lifecycle {
    ignore_changes = [secret_string]
  }
}

# Google and Apple sign-in (owner 2026-12-22): one JSON value with the
# Google web OAuth client and the Sign in with Apple key (see
# parla_server/lib/src/auth/social_sign_in.dart). Created with the
# placeholder "unset", which the server treats as "both off", so the task
# always starts; deploy/aws/put-prod-sign-in-secret.sh stores the real value
# once, so the client secret and the .p8 key never pass through Terraform,
# its state or chat.
resource "aws_secretsmanager_secret" "sign_in" {
  name                    = "${var.name}/sign-in"
  description             = "Google and Apple sign-in settings (SERVERPOD_PASSWORD_socialSignIn)"
  kms_key_id              = aws_kms_key.main.arn
  recovery_window_in_days = 7
}

resource "aws_secretsmanager_secret_version" "sign_in_placeholder" {
  secret_id     = aws_secretsmanager_secret.sign_in.id
  secret_string = "unset"

  lifecycle {
    ignore_changes = [secret_string]
  }
}
