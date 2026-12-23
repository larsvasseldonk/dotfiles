#!/usr/bin/env bash

set -e

cd "$(dirname "${BASH_SOURCE[0]}")"

pretty_print() {
    printf "\n%b\n" "$1"
}

# Installing Homebrew

if ! command -v brew &>/dev/null; then
    pretty_print "💁‍♀️ Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Apple Silicon uses /opt/homebrew, Intel uses /usr/local
    BREW_BIN="/opt/homebrew/bin/brew"
    [ -x "$BREW_BIN" ] || BREW_BIN="/usr/local/bin/brew"

    # Make brew available now and in new terminals
    eval "$("$BREW_BIN" shellenv)"
    if ! grep -qs "brew shellenv" ~/.zprofile; then
        printf '\n# Set PATH, MANPATH, etc., for Homebrew.\neval "$(%s shellenv)"\n' "$BREW_BIN" >> ~/.zprofile
    fi
else
    pretty_print "🙆‍♀️ You already have Homebrew installed... good job!"
fi

# Updating brew

pretty_print "💁‍♀️ Updating brew formulas..."
brew update

# Installing essentials

pretty_print "💁‍♀️ Installing essentials..."
brew bundle || pretty_print "⚠️  Some items failed to install, see above. Continuing..."

# Installing UV tools

pretty_print "💁‍♀️ Installing UV tools..."
uv tool install dirdotenv
