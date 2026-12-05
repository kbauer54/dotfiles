# ====================
# Environment Variables
# ====================

export PATH="$PATH:/Applications/PyCharm.app/Contents/MacOS"

# ====================
# Starship Prompt
# ====================

eval "$(starship init zsh)"

# ====================
# Configuration Shortcuts
# ====================

alias ghostconfig='nvim "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"'
alias zshconfig='nvim ~/.zshrc'
alias reload='source ~/.zshrc'
alias starconfig='nvim ~/.config/starship.toml'
alias fastconfig='nvim ~/.config/fastfetch/config.jsonc'

# ====================
# Directory Listings
# ====================

alias ls='eza --icons --group-directories-first'
alias ll='eza -lh --icons --group-directories-first --git'
alias la='eza -lah --icons --group-directories-first --git'
alias lt='eza --tree --icons --level=2'

# ====================
# Directory Navigation
# ====================

eval "$(zoxide init zsh)"

# ====================
# Startup Display
# ====================

if [[ -z "$FASTFETCH_SHOWN" ]]; then
	fastfetch
	FASTFETCH_SHOWN=1
fi

# ====================
# Fuzzy Finder
# ====================

source <(fzf --zsh)

# ====================
# Zsh Plugins
# ====================

source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ====================
# File Viewing
# ====================

alias cat='bat --paging=never'
