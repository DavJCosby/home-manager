{ pkgs, ... }:

{
  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  nix = {
    package = pkgs.nix;

    settings = {
      extra-experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };

  home.packages = with pkgs; [
    git
    just
    jq
    curl

    fzf
    fd
    eza
    ripgrep
    zoxide
    delta

    zsh-fzf-tab
    zsh-autosuggestions
    zsh-completions
    zsh-syntax-highlighting
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = false;
    silent = true;
  };

  programs.bat = {
    enable = true;

    config = {
      theme = "ansi";
      paging = "never";
      style = "plain";
    };
  };

  programs.lazygit = {
    enable = true;

    settings.gui.theme = {
      activeBorderColor = [ "#a7c080" "bold" ];
      inactiveBorderColor = [ "#859289" ];
      selectedLineBgColor = [ "#414b50" ];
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
