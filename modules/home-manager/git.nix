{ pkgs, ... }: {
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "groot314";
        email = "1497989+groot314@users.noreply.github.com";
      };

      init.defaultBranch = "main";
      pull.rebase = true;
      # Reset the inherited macOS helper before using glab for GitLab.com.
      credential."https://gitlab.com".helper = [ "" "!${pkgs.glab}/bin/glab auth git-credential" ];
    };

    includes = [
      {
        condition = "gitdir:~/Files/gitlabBunker/";
        contents = {
          commit.gpgSign = true;
          gpg.format = "ssh";
          gpg.ssh.program = "${pkgs.openssh}/bin/ssh-keygen";
          user.signingKey = "~/.ssh/id_ed25519_sk_git_yk1";
        };
      }
    ];

    ignores = [
      ".DS_Store"
      "*.swp"
      "*.swo"
      "*~"
      ".direnv"
      ".envrc"
    ];
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      navigate = true;
      light = false;
      line-numbers = true;
    };
  };
}
