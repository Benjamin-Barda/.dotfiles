# Modern bash setup (added 2026-12-14). Loaded from ~/.bashrc.
# To undo everything: remove the "modern.sh" line at the end of ~/.bashrc.
# Each tool is only used if it is installed, so this file is safe on its own.

# Only for interactive shells
[[ $- != *i* ]] && return

# ---------- History ----------
HISTSIZE=100000
HISTFILESIZE=200000
HISTCONTROL=ignoreboth:erasedups
HISTTIMEFORMAT='%F %T  '
shopt -s histappend cmdhist
# Save each command right away so history is shared across terminal tabs
PROMPT_COMMAND="history -a${PROMPT_COMMAND:+; $PROMPT_COMMAND}"

# ---------- Shell behaviour ----------
shopt -s autocd cdspell dirspell globstar checkwinsize

# ---------- Completion and keys (readline) ----------
bind 'set completion-ignore-case on'
bind 'set show-all-if-ambiguous on'
bind 'set colored-stats on'
bind 'set colored-completion-prefix on'
bind 'set mark-symlinked-directories on'
# Tab cycles through matches (Shift+Tab goes back). The first Tab fills in
# the common part and lists the options; each further Tab picks the next one.
bind 'set menu-complete-display-prefix on'
bind 'TAB: menu-complete'
bind '"\e[Z": menu-complete-backward'
# Up/Down search history for what you've already typed
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# ---------- ls -> eza ----------
if command -v eza >/dev/null; then
  alias ls='eza --group-directories-first --icons=auto'
  alias ll='eza -l --git --group-directories-first --icons=auto --time-style=relative'
  alias la='eza -la --git --group-directories-first --icons=auto --time-style=relative'
  alias lt='eza --tree --level=2 --icons=auto --git-ignore'
fi

# ---------- cat -> bat ----------
if command -v batcat >/dev/null; then
  alias bat='batcat'
  alias cat='batcat --paging=never --style=plain'
  export MANPAGER="sh -c 'col -bx | batcat -l man -p'"
  export MANROFFOPT='-c'
fi

# ---------- fzf (Ctrl+R history, Ctrl+T files, Alt+C cd) ----------
if command -v fzf >/dev/null; then
  [ -f /usr/share/doc/fzf/examples/key-bindings.bash ] && . /usr/share/doc/fzf/examples/key-bindings.bash
  [ -f /usr/share/doc/fzf/examples/completion.bash ] && . /usr/share/doc/fzf/examples/completion.bash
  export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border=rounded --info=inline'
  if command -v rg >/dev/null; then
    export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  fi
  command -v batcat >/dev/null && export FZF_CTRL_T_OPTS="--preview 'batcat --color=always --style=numbers --line-range=:200 {}'"
fi

# ---------- Prompt (keep last) ----------
command -v starship >/dev/null && eval "$(starship init bash)"

# ---------- zoxide (z <part of folder name>) ----------
# Must come after Starship so its hook stays in PROMPT_COMMAND
command -v zoxide >/dev/null && eval "$(zoxide init bash)"
