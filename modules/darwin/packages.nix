{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    vim
    neovim
    opencode
    go
    nodejs_22
    gh
    glab
    direnv
    rustup
    ripgrep
    opentofu
    go-task
    rsync
    k9s
    kubernetes-helm
    kubeseal
    glow
    htop
    openssh
    yubikey-manager
  ];
}
