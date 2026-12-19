# ~/.zshrc: shared zsh settings (dotfiles repo, stow package "zsh").
# Settings for one machine only go in ~/.zshrc.local, which is not in the repo.

# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=50000                 # lines kept in memory
SAVEHIST=10000                 # lines saved in HISTFILE
setopt extended_history        # save the time and duration of each command
setopt share_history           # share history between open terminals
setopt hist_ignore_dups        # do not save the same command twice in a row
setopt hist_ignore_space       # do not save commands that start with a space
setopt hist_expire_dups_first  # when the history is full, remove duplicates first
setopt hist_verify             # show a history expansion (!!, !$) before running it

# --- General ---
setopt auto_cd                 # type a folder name to go there, without cd
setopt interactive_comments    # allow # comments on the command line

# --- Colors ---
eval "$(dircolors -b)"         # sets LS_COLORS
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# --- Completion ---
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select                          # Tab menu, move with arrow keys
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'   # case-insensitive
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"     # same colors as ls

# --- Keys ---
bindkey -e                     # emacs-style keys: Ctrl+A start, Ctrl+E end, ...
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search     # Up: previous command that starts with what you typed
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search   # Down: next one
bindkey '^[OB' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line               # Home
bindkey '^[[F' end-of-line                     # End
bindkey '^[[3~' delete-char                    # Delete
bindkey '^[[1;5D' backward-word                # Ctrl+Left
bindkey '^[[1;5C' forward-word                 # Ctrl+Right

# --- Plugins (from apt) ---
[[ -r /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
	source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# --- This machine only ---
[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local

# --- Prompt ---
command -v starship >/dev/null && eval "$(starship init zsh)"

# Syntax highlighting must be loaded last.
[[ -r /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
	source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
