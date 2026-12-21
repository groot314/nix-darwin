{ pkgs, lib, unstablePkgs, ... }: {
  # here go the darwin preferences and config items
  programs.zsh.enable = true;
  security.pam.services.sudo_local.touchIdAuth = true;
  users.users.groot.home = "/Users/groot";
  users.users.groot.shell = pkgs.zsh;

  # Platform configuration
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  nixpkgs.overlays = [
    (final: prev: {
      opencode = unstablePkgs.opencode;
    })
  ];

  imports = [
    ./packages.nix
    ./settings/homebrew.nix
    ./settings/environment.nix
    ./settings/system.nix
  ];
}
