{ ... }:

{
  # Fastfetch system information display
  programs.fastfetch = {
    enable = true;

    settings = {
      # Small distro logo
      logo.type = "small";

      # Modules with no result (e.g. DE on a bare WM setup) are hidden automatically
      modules = [
        { type = "os"; key = "OS"; }
        { type = "kernel"; key = "Kernel"; }
        { type = "uptime"; key = "Uptime"; }
        { type = "packages"; key = "Packages"; }
        { type = "terminal"; key = "Terminal"; }
        { type = "shell"; key = "Shell"; }
        { type = "de"; key = "DE"; }
        { type = "wm"; key = "WM"; }
        { type = "cpu"; key = "CPU"; }
        { type = "memory"; key = "Memory"; }
        { type = "swap"; key = "Swap"; }
        { type = "disk"; key = "Disk (/)"; folders = "/"; }
      ];
    };
  };
}
