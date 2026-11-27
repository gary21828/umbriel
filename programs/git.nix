{ ... }:

{
  # Git configuration
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Gary";
        email = "gary@email.com";
      };

      init.defaultBranch = "main";
      pull.rebase = true;
      core.editor = "nvim";
    };
  };

  # Terminal UI for Git (also provides the `lg` shell wrapper)
  programs.lazygit.enable = true;
}
