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

export FZF_DEFAULT_OPTS='--layout=reverse --height=60% --border --color=fg:#d3c6aa,bg:#2d353b,fg+:#a7c080,bg+:#475258,hl:#e67e80,hl+:#dbbc7f,prompt:#a7c080,pointer:#7fbbb3,info:#d699b6'
export FZF_CTRL_T_COMMAND='fd --hidden --exclude .git'
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
[[ -t 0 && -o zle ]] && source "$HOME/.nix-profile/share/fzf/key-bindings.zsh"
zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:*' fzf-flags '--preview-window=right:50%:wrap'
zstyle ':fzf-tab:*' fzf-preview '
  if [[ -d "$realpath" ]]; then
    eza --color=always -a -- "$realpath" | head -100
  elif [[ -f "$realpath" ]]; then
    bat --color=always --line-range=:150 -- "$realpath"
  fi'
zstyle ':fzf-tab:complete:git-(switch|checkout|branch):*' fzf-preview '
  git log --color=always --oneline --decorate -12 --end-of-options "$word" -- 2>/dev/null ||
    if [[ -f "$realpath" ]]; then bat --color=always --line-range=:150 -- "$realpath"; fi'
source "$HOME/.nix-profile/share/fzf-tab/fzf-tab.plugin.zsh"

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#859289'
source "$HOME/.nix-profile/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$HOME/.nix-profile/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
ZSH_HIGHLIGHT_STYLES[command]='fg=#a7c080'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#e67e80'
