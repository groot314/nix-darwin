{ pkgs, ... }: {
  imports = [
    ./zsh.nix
    ./git.nix
  ];

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = [ "config.local" ];
  };

  home = {
    username = "groot";
    homeDirectory = "/Users/groot";
    stateVersion = "25.11";

    file.".p10k.zsh".source = ./config/p10k.zsh;
  };
}
