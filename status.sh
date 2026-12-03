#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
[ -f .deploy/env ] && . .deploy/env
: "${DEPLOY_HOST:?set DEPLOY_HOST in .deploy/env}"
: "${DEPLOY_USER:?set DEPLOY_USER in .deploy/env}"
exec ssh -i .deploy/status_ed25519 -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new "$DEPLOY_USER@$DEPLOY_HOST"
