#!/usr/bin/env bash
# AI Meets the API: workspace setup for macOS
# Safe to run more than once. Installs only what is missing, then checks everything.
# Usage:  bash setup.sh                  (everything)
#         bash setup.sh --no-claude-code  (skip Claude Code)

set -u
NO_CLAUDE_CODE=0; [ "${1:-}" = "--no-claude-code" ] && NO_CLAUDE_CODE=1
PY_PACKAGES="mistapi requests openpyxl python-dotenv pyyaml"
PY_PRE_PACKAGES="pycentral"
CERT_BUNDLE="$HOME/.certs/macos-bundle.pem"
RC="$HOME/.zshrc"
PASS=0; FAIL=0

ok()   { echo "  [OK]   $1"; PASS=$((PASS+1)); }
bad()  { echo "  [FAIL] $1"; FAIL=$((FAIL+1)); }
step() { echo; echo "== $1"; }
has()  { command -v "$1" >/dev/null 2>&1; }

[ "$(uname)" = "Darwin" ] || { echo "This script is for macOS."; exit 1; }

step "1. Homebrew"
if ! has brew; then
  echo "  Installing Homebrew (you may be asked for your Mac password)..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
    grep -q 'brew shellenv' "$RC" 2>/dev/null || echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$RC"
  fi
fi
has brew && ok "Homebrew $(brew --version | head -1 | awk '{print $2}')" || bad "Homebrew not found"

step "2. Command-line tools"
for f in python@3.12 git gh; do
  brew list "$f" >/dev/null 2>&1 || { echo "  Installing $f..."; brew install "$f"; }
done
PY="$(brew --prefix python@3.12)/bin/python3.12"
[ -x "$PY" ] && ok "Python $("$PY" --version | awk '{print $2}')" || bad "Python 3.12 not found"
has git && ok "Git $(git --version | awk '{print $3}')" || bad "Git not found"
has gh  && ok "GitHub CLI $(gh --version | head -1 | awk '{print $3}')" || bad "GitHub CLI not found"

step "3. Claude Code (optional)"
if [ "$NO_CLAUDE_CODE" -eq 1 ]; then
  echo "  Skipped (--no-claude-code)."
else
  if ! has claude; then
    echo "  Installing Claude Code (see https://code.claude.com/docs/en/setup)..."
    brew install --cask claude-code
  fi
  has claude && ok "Claude Code $(claude --version 2>/dev/null | awk '{print $1}')" || bad "Claude Code not found"
fi

step "4. Company network certificates (laptops with TLS inspection)"
if "$PY" -c "import urllib.request; urllib.request.urlopen('https://api.mist.com', timeout=10)" 2>&1 | grep -q CERTIFICATE_VERIFY_FAILED; then
  echo "  TLS inspection detected. Building a certificate bundle from the macOS keychain..."
  mkdir -p "$(dirname "$CERT_BUNDLE")"
  security find-certificate -a -p /Library/Keychains/System.keychain \
    /System/Library/Keychains/SystemRootCertificates.keychain > "$CERT_BUNDLE"
  for v in SSL_CERT_FILE REQUESTS_CA_BUNDLE NODE_EXTRA_CA_CERTS; do
    grep -q "export $v=" "$RC" 2>/dev/null || echo "export $v=\"$CERT_BUNDLE\"" >> "$RC"
    export "$v=$CERT_BUNDLE"
  done
  git config --global http.sslCAInfo "$CERT_BUNDLE"
fi
if "$PY" -c "import urllib.request; urllib.request.urlopen('https://api.mist.com', timeout=10)" 2>&1 | grep -q CERTIFICATE_VERIFY_FAILED; then
  bad "HTTPS still fails certificate checks. Ask IT for the company root certificate."
else
  ok "HTTPS to the vendor APIs works"
fi

step "5. Python libraries"
# Installed for your user only. --break-system-packages is needed because Homebrew's
# Python blocks installs into its own folders; --user keeps them out of those folders.
"$PY" -m pip install --quiet --user --break-system-packages --upgrade $PY_PACKAGES
"$PY" -m pip install --quiet --user --break-system-packages --upgrade --pre $PY_PRE_PACKAGES
for m in mistapi pycentral requests openpyxl dotenv yaml; do
  "$PY" -c "import $m" 2>/dev/null && ok "import $m" || bad "import $m"
done

step "6. Git identity"
if [ -z "$(git config --global user.name)" ] || [ -z "$(git config --global user.email)" ]; then
  bad "Git name or email not set. Run: git config --global user.name \"Your Name\" and git config --global user.email you@company.com"
else
  ok "Git identity: $(git config --global user.name) <$(git config --global user.email)>"
fi

step "7. GitHub sign-in"
if gh auth status >/dev/null 2>&1; then
  ok "Signed in to GitHub as $(gh api user --jq .login 2>/dev/null)"
else
  bad "Not signed in to GitHub. Run: gh auth login   (choose GitHub.com, HTTPS, sign in with a browser)"
fi

echo
echo "== Result: $PASS passed, $FAIL to fix"
[ "$FAIL" -eq 0 ] && echo "Workspace ready. Open a new terminal window so the settings take effect." \
                  || echo "Fix the items marked [FAIL], then run this script again."
echo "Python to use from now on: $PY"
