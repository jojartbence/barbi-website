#!/usr/bin/env bash

set -euo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

CONFIG_FILE="$REPO_ROOT/config/deploy.config"

if [[ ! -f "$CONFIG_FILE" ]]; then
  printf 'Missing %s. Copy config/deploy.config.example and fill in the destination.\n' \
    "$CONFIG_FILE" >&2
  exit 1
fi

source "$CONFIG_FILE"

for setting in DEPLOY_USER DEPLOY_HOST DEPLOY_ROOT DEPLOY_WEBSITE DEPLOY_SSH_KEY; do
  if [[ -z "${!setting:-}" ]]; then
    printf 'Missing required setting: %s\n' "$setting" >&2
    exit 1
  fi
done

SSH_PUBLIC_KEY="${DEPLOY_SSH_KEY}.pub"

for command_name in npm rsync ssh ssh-add; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    printf 'Required command not found: %s\n' "$command_name" >&2
    exit 1
  fi
done

if [[ ! -r "$SSH_PUBLIC_KEY" ]]; then
  printf 'Deployment public key not found: %s\n' "$SSH_PUBLIC_KEY" >&2
  exit 1
fi

if ! ssh-add -l >/dev/null 2>&1; then
  printf 'No SSH identity is loaded. Run "ssh-add %s" in your terminal, then retry.\n' \
    "$DEPLOY_SSH_KEY" >&2
  exit 1
fi

SSH_OPTIONS=(-i "$SSH_PUBLIC_KEY" -o IdentitiesOnly=yes -o BatchMode=yes)
DEPLOY_TARGET="${DEPLOY_USER}@${DEPLOY_HOST}"

printf 'Checking SSH authentication for %s...\n' "$DEPLOY_TARGET"
if ! ssh "${SSH_OPTIONS[@]}" "$DEPLOY_TARGET" true; then
  printf 'SSH authentication failed. Check that the deployment key is loaded and its public key is installed on the host.\n' >&2
  exit 1
fi

printf 'Building production site...\n'
npm run build

BROWSER_OUTPUT="$REPO_ROOT/dist/barbi-website/browser"
if [[ ! -f "$BROWSER_OUTPUT/index.html" ]]; then
  printf 'Expected browser output was not generated: %s\n' "$BROWSER_OUTPUT" >&2
  exit 1
fi

REMOTE_PATH="${DEPLOY_ROOT%/}/${DEPLOY_WEBSITE}/"
printf 'Uploading browser files to %s:%s\n' "$DEPLOY_TARGET" "$REMOTE_PATH"
rsync -avz \
  -e "ssh -i $SSH_PUBLIC_KEY -o IdentitiesOnly=yes -o BatchMode=yes" \
  "$BROWSER_OUTPUT/" \
  "${DEPLOY_TARGET}:${REMOTE_PATH}"

printf 'Deployment transfer completed.\n'
