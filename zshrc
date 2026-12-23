# 1. PATHS - first, so everything below can find its commands
BREW_PREFIX="${BREW_PREFIX:-/opt/homebrew}"
[[ ! -d "$BREW_PREFIX" ]] && BREW_PREFIX="/usr/local"
typeset -U path fpath  # Skip duplicate entries
export PATH="$HOME/.local/bin:$BREW_PREFIX/bin:$PATH"

# 2. TAB COMPLETION - for git, gh, uv, brew and others
fpath=("$BREW_PREFIX/share/zsh/site-functions" $fpath)
autoload -Uz compinit && compinit

# 3. HISTORY SETTINGS
# These ensure terminal remembers what I typed even after a restart.
HISTSIZE=5000
SAVEHIST=5000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY         # Share history between different terminal windows
setopt HIST_IGNORE_ALL_DUPS  # Keep only the latest copy of a repeated command

# 4. TOOLS
eval "$(zoxide init zsh)"         # z: jump to a folder, zi: pick from a list
source <(fzf --zsh)               # Ctrl+R: history, Ctrl+T: files
eval "$(dirdotenv hook zsh)"      # Load environment variables when entering a directory

# 5. CUSTOM ALIASES
alias gcfg='nano ~/.config/ghostty/config'
alias zcfg='nano ~/.zshrc'
alias reload='exec zsh'

# 6. CUSTOM PROMPT
# Shows: (venv) directory (branch) >
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' (%b)'
setopt PROMPT_SUBST
PROMPT='%F{cyan}%1~%f%F{yellow}${vcs_info_msg_0_}%f > '

# 7. PLUGINS - syntax highlighting has to be loaded last
source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" 2>/dev/null
source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" 2>/dev/null
