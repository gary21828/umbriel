{ config, pkgs, hostname, username, flakeDir, ... }:

{
  # Hardware
  imports = [ ./hardware-configuration.nix ];

  # Mount options for the existing mounts declared in hardware-configuration.nix.
  # NixOS concatenates list options, so these add to (rather than replace) the
  # "subvol=..." options defined there. Compression is effectively filesystem-wide;
  # setting it consistently on every mount of this device is intentional.
  fileSystems."/".options = [ "noatime" "compress=zstd:1" ];
  fileSystems."/home".options = [ "noatime" "compress=zstd:1" ];
  fileSystems."/nix".options = [ "noatime" "compress=zstd:1" ];

  # Additional Btrfs subvolumes on the same filesystem as / (see
  # hardware-configuration.nix). Create these on-disk before rebuilding so
  # the mount units have something to mount.
  fileSystems."/.snapshots" = {
    device = "/dev/disk/by-uuid/12b518e8-d46f-48e7-92b6-d9d8c3296661";
    fsType = "btrfs";
    options = [ "subvol=@snapshots" "noatime" "compress=zstd:1" ];
  };

  fileSystems."/var/log" = {
    device = "/dev/disk/by-uuid/12b518e8-d46f-48e7-92b6-d9d8c3296661";
    fsType = "btrfs";
    options = [ "subvol=@log" "noatime" "compress=zstd:1" ];
  };

  # Bootloader
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 10;
  };
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 5;

  # Non-free redistributable firmware and Intel microcode updates.
  hardware.enableRedistributableFirmware = true;

  # Compressed RAM swap instead of disk-backed swap.
  zramSwap.enable = true;

  # Prefer swapping idle pages into zram instead of dropping caches.
  boot.kernel.sysctl."vm.swappiness" = 100;

  # Networking
  networking.hostName = hostname;
  networking.networkmanager.enable = true;

  # Time and locale
  time.timeZone = "America/Edmonton";
  i18n.defaultLocale = "en_CA.UTF-8";

  # Input method (Wayland Fcitx5 with Chinese addons)
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = [ pkgs.qt6Packages.fcitx5-chinese-addons ];
    };
  };

  # Graphics (Intel HD 4600, Haswell / Gen7.5; same as the niri repo)
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-vaapi-driver # i965 VA-API backend for Haswell
      libva-utils # vainfo
    ];
  };

  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  # Bluetooth (Noctalia's control center provides the UI)
  hardware.bluetooth.enable = true;

  # Power / device management
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  # Printing (CUPS). Avahi provides mDNS/DNS-SD so network printers are
  # discovered automatically; nssmdns4 also resolves `.local` hostnames.
  # openFirewall defaults to true, which opens UDP 5353 for mDNS.
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };

  # Desktop (Umbriel compositor with tuigreet as the login manager)
  programs.umbriel.enable = true;
  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-user-session --asterisks --cmd ${config.programs.umbriel.package}/bin/start-umbriel";
      };
    };
  };

  # Primary user
  users.users.${username} = {
    isNormalUser = true;
    description = username;
    # Device access (sound, webcam, GPU, input) is granted per-session by
    # systemd-logind uaccess ACLs, so only sudo and NetworkManager control
    # are needed here.
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };

  # System-wide browser
  programs.firefox.enable = true;

  # Allow unfree software
  nixpkgs.config.allowUnfree = true;

  # Flake helper and scheduled store cleanup
  programs.nh = {
    enable = true;
    # Include the local hardware module even when ignored by Git.
    flake = "path:${flakeDir}";
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 3";
    };
  };

  # Nix settings
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;

    # Pre-built Umbriel and its portal; avoids compiling them locally.
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  # System packages (essentials; desktop apps in home-manager)
  environment.systemPackages = with pkgs; [
    # Umbriel starts Xwayland itself; no xwayland-satellite helper is needed.
    polkit_gnome
    wl-clipboard
    xdg-utils
  ];

  # Base font families used by the desktop config
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      # Noto Sans / Noto Sans Mono (used by Noctalia and GTK). enableDefaultPackages
      # provides the CJK and emoji Noto variants, but not the base package.
      noto-fonts
      # Maple Mono NF CN (used by Alacritty)
      maple-mono.NF-CN-unhinted
    ];
  };

  # Make Electron apps use Wayland natively and set the default editor.
  # nixpkgs sets EDITOR=nano via mkDefault, so this wins. Session-level
  # variables (not just bash) so GUI apps launched by Umbriel/Luciole see them.
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    EDITOR = "micro";
    VISUAL = "micro";
  };

  # Polkit authentication agent for the graphical session. Umbriel starts
  # Noctalia via [general] autostart and handles idle/lock itself, so there is
  # no separate swayidle/swaylock unit. Umbriel queues graphical-session.target
  # only after its display and IPC sockets are ready.
  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome authentication agent";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
    };
  };

  # Baseline for new installations. Preserve an existing machine’s original
  # state version unless its migration implications have been reviewed.
  system.stateVersion = "26.11";
}
