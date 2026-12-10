# Northbridge Accessibility Lab — shared zsh config
# Tested on macOS 15 runners.

# Prompt: short, boring, readable over screen-reader announcements
PROMPT='%1~ %# '
RPROMPT=''

# History shared across lab machines
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS

# Editor for quick commits during test passes
export EDITOR=vim

# Private lab packages live on GitHub Packages
export NPM_CONFIG_SCOPE="@nsu-a11y-lab"
source "$HOME/.npmrc.zsh" 2>/dev/null || true

# Aliases we use every week
alias vo-test='npm test -- --runInBand'         # VoiceOver smoke tests are serial
alias vo-report='npm run report'
alias lab-update='npm update && npm audit'
alias g='git'
alias gst='git status -sb'
alias gco='git checkout'
