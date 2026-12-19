# Include completions installed by Nix and rustup even if another tool ran compinit.
typeset -U fpath
fpath=(
  "$HOME/.nix-profile/share/zsh/site-functions"
  /nix/var/nix/profiles/default/share/zsh/site-functions(N/)
  ${RUSTUP_HOME:-$HOME/.rustup}/toolchains/stable-*/share/zsh/site-functions(N/)
  $fpath
)
autoload -Uz compinit
compinit -i
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu no
eval "$(zoxide init zsh --cmd cd)"
# Keep normal directory completion on Tab. Use cdi for the history picker.
compdef _cd cd

export FZF_DEFAULT_OPTS='--layout=reverse --height=60% --border --color=fg:#d3c6aa,bg:#272e33,fg+:#a7c080,bg+:#414b50,hl:#e67e80,hl+:#dbbc7f,prompt:#a7c080,pointer:#7fbbb3,info:#d699b6,border:#859289,separator:#859289,scrollbar:#859289,marker:#a7c080,spinner:#83c092,header:#7fbbb3,preview-bg:#272e33,preview-fg:#d3c6aa'
export FZF_CTRL_T_COMMAND='fd --hidden --exclude .git'
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
[[ -t 0 && -o zle ]] && source "$HOME/.nix-profile/share/fzf/key-bindings.zsh"
zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:*' fzf-flags '--preview-window=right:50%:wrap'
zstyle ':fzf-tab:*' fzf-preview '
  if [[ -d "$realpath" ]]; then
    eza --color=always -1a -- "$realpath" | head -100
  elif [[ -f "$realpath" ]]; then
    bat --color=always --line-range=:150 -- "$realpath"
  fi'
zstyle ':fzf-tab:complete:git-(switch|checkout|branch):*' fzf-preview '
  git log --color=never --oneline --decorate -12 --end-of-options "$word" -- 2>/dev/null ||
    if [[ -f "$realpath" ]]; then bat --color=always --line-range=:150 -- "$realpath"; fi'
source "$HOME/.nix-profile/share/fzf-tab/fzf-tab.plugin.zsh"

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#859289'
source "$HOME/.nix-profile/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
# The plugin cancels the previous async worker on each edit.
_zsh_autosuggest_strategy_paused_history() {
  (( ${#1} >= 4 )) || return 0
  # zselect measures time in hundredths of a second.
  zmodload zsh/zselect
  zselect -t 50 || true
  _zsh_autosuggest_strategy_history "$1"
}
ZSH_AUTOSUGGEST_STRATEGY=(paused_history)

source "$HOME/.nix-profile/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
# Everforest Dark Hard. Zoxide implements cd as a function.
() {
  local key
  for key in arg0 command function builtin alias suffix-alias precommand autodirectory; do
    ZSH_HIGHLIGHT_STYLES[$key]='fg=#a7c080'
  done
  for key in reserved-word redirection single-quoted-argument double-quoted-argument dollar-quoted-argument; do
    ZSH_HIGHLIGHT_STYLES[$key]='fg=#dbbc7f'
  done
  for key in globbing history-expansion global-alias rc-quote dollar-double-quoted-argument back-double-quoted-argument back-dollar-quoted-argument; do
    ZSH_HIGHLIGHT_STYLES[$key]='fg=#7fbbb3'
  done
  for key in command-substitution-delimiter process-substitution-delimiter back-quoted-argument-delimiter; do
    ZSH_HIGHLIGHT_STYLES[$key]='fg=#d699b6'
  done
}
ZSH_HIGHLIGHT_STYLES[comment]='fg=#859289'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#e67e80'

# Clear eza's built-in ANSI file-type colors before setting true-color values.
export EZA_COLORS='reset:di=38;2;127;187;179:ex=38;2;167;192;128:ln=38;2;131;192;146:or=38;2;230;126;128:*.md=38;2;219;188;127'

# Starship counts ~ as a component. Restore it only when it was truncated.
_dev_path_prefix() {
  unset DEV_PATH_PREFIX
  case "$PWD" in
    "$HOME"/*/*/*) export DEV_PATH_PREFIX='~/.../' ;;
    "$HOME"/*/*)   export DEV_PATH_PREFIX='~/' ;;
    "$HOME"|"$HOME"/*) ;;
    /*/*/*) export DEV_PATH_PREFIX='/.../' ;;
  esac
}
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _dev_path_prefix
_dev_path_prefix
