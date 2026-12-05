#!/bin/bash
# Installs the Node.js version pinned in .nvmrc and the project's dependencies
# for Claude Code cloud sessions.
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}"

# Install the Node.js version from .nvmrc if it is missing. nvm.sh reads unset
# variables, so relax `set -u` while it runs.
export NVM_DIR="${NVM_DIR:-/opt/nvm}"
set +u
# shellcheck source=/dev/null
. "$NVM_DIR/nvm.sh" --no-use
if ! nvm use --silent >/dev/null 2>&1; then
  nvm install --no-progress >&2
  nvm use --silent >/dev/null
fi
set -u
node_bin="$(dirname "$(nvm which current)")"
export PATH="$node_bin:$PATH"

# Node 25+ no longer ships Corepack, so install pnpm into this Node if needed.
if ! command -v pnpm >/dev/null; then
  npm install --global pnpm >&2
fi

# Put this Node.js first on the PATH for the rest of the session.
if [ -n "${CLAUDE_ENV_FILE:-}" ]; then
  echo "export PATH=\"$node_bin:\$PATH\"" >>"$CLAUDE_ENV_FILE"
fi

# Run the install only if a listed file has changed since the install last succeeded.
hashes=node_modules/.session-start.sha256
if ! sha256sum --check --status "$hashes" 2>/dev/null; then
  # Delete the old hashes first, so a failed install runs again next time.
  rm -f "$hashes"

  pnpm install >&2

  # .nvmrc is listed because native dependencies are built for a specific Node.js version.
  sha256sum .claude/hooks/session-start.sh .nvmrc .npmrc package.json pnpm-lock.yaml \
    pnpm-workspace.yaml >"$hashes" 2>/dev/null || rm -f "$hashes"
fi
