#!/usr/bin/env bash

# 1. Go to the directory of this script, wherever it's run from
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1
DOTFILES_DIR="$(pwd)"

# 2. Ask before changing anything
read -p "This will update and link your config. Proceed? (y/n) " -n 1
echo ""
[[ $REPLY =~ ^[Yy]$ ]] || exit 0

# 3. Update the repo
echo "📥 Pulling latest changes..."
git pull origin main

# 4. Run the brew script
if [ -f "./brew.sh" ]; then
    echo "🍺 Running Homebrew setup..."
    bash ./brew.sh || echo "⚠️  Homebrew setup had problems, continuing..."
fi

# 5. Link the config files, so edits in the repo are instant
echo "🔗 Linking config files..."
mkdir -p ~/.config/ghostty
ln -sf "$DOTFILES_DIR/zshrc" ~/.zshrc
ln -sf "$DOTFILES_DIR/.gitconfig" ~/.gitconfig
ln -sf "$DOTFILES_DIR/ghostty/config" ~/.config/ghostty/config

echo "✅ Setup complete! Open a new terminal window to load your config."
