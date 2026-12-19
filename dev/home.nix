{ pkgs, ... }:
{
  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
  home.packages = with pkgs; [
    just fzf zsh-fzf-tab zsh-autosuggestions zsh-completions zoxide
    zsh-syntax-highlighting fd eza ripgrep delta
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = false;
  };

  programs.bat = {
    enable = true;
    config = { theme = "ansi"; paging = "never"; style = "plain"; };
  };
  programs.lazygit = {
    enable = true;
    settings.gui.theme = {
      activeBorderColor = [ "#a7c080" "bold" ];
      inactiveBorderColor = [ "#859289" ];
      selectedLineBgColor = [ "#414b50" ];
      optionsTextColor = [ "#7fbbb3" ];
      unstagedChangesColor = [ "#e67e80" ];
    };
  };
  programs.starship = {
    enable = true;
    settings = import ./prompt.nix;
  };

  home.file.".config/dev-shell/init.zsh".text = ''
    export PATH="$HOME/.nix-profile/bin:$PATH"
    source ${./aliases.zsh}
    eval "$(${pkgs.starship}/bin/starship init zsh)"
    eval "$(${pkgs.direnv}/bin/direnv hook zsh)"
    source ${./completion.zsh}
  '';
}
