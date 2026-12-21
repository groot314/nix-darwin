# You will still need to install Brew this is the line on https://brew.sh
# /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
{ pkgs, ... }: {
  homebrew = {
    prefix = "/opt/homebrew";
    enable = true;
    global = {
      brewfile = true;
    };
    casks = [
      "docker-desktop"
      "yubico-authenticator"
    ];
    taps = [
    ];
    brews = [
      "kubernetes-cli"
      "pgcli"
      "tmux"
      {
        name = "ollama";
        start_service = true;
      }
    ];

    extraConfig = ''
    '';
  };
}
