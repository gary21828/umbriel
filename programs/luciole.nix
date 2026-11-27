{ inputs, ... }:
{
  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };
}
