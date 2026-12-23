{
  config,
  lib,
  pkgs,
  ...
}: {
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.firewall.allowedTCPPorts = [2234];
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = false;

  # DC: America/New_York, RACINE: America/Chicago, ET: Africa/Addis_Ababa
  time.timeZone = "Africa/Addis_Ababa";
  i18n.defaultLocale = "en_US.UTF-8";

  hardware.bluetooth.enable = true;

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-m17n
      fcitx5-table-other
      fcitx5-table-extra
      qt6Packages.fcitx5-chinese-addons # provides the table engine
      fcitx5-gtk
    ];
    fcitx5.waylandFrontend = true;
    fcitx5.settings.globalOptions.Behaviour = {
      OverrideXkbOption = true;
      CustomXkbOption = "caps:escape";
    };
  };

  fonts.packages = with pkgs; [
    libertinus
    times-newer-roman
    source-serif-pro
    noto-fonts
    stix-two
    lmodern
    nerd-fonts.jetbrains-mono
    nerd-fonts.iosevka-term
    roboto
    alegreya
    courier-prime
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts.monospace = ["JetBrainsMono NF"];
    defaultFonts.serif = ["Source Serif Pro"];
    defaultFonts.sansSerif = ["IosevkaTerm Nerd Font"];
  };

  services.xserver.desktopManager.runXdgAutostartIfNone = true;
  services.xserver.enable = true;
  qt.enable = true;

  # documentation.man.enable = true;

  services.openssh.enable = true;
  services.xserver.xkb.layout = "us";
  services.xserver.xkb.options = "caps:escape";
  security.polkit.enable = true;
  services.auto-cpufreq.enable = true;

  powerManagement.enable = true;
  services.printing.enable = true;
  services.blueman.enable = true;
  services.gvfs.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.${config.username} = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
      "input"
      "uinput"
      "audio"
      "dialout"
      "kvm"
      "adbusers"
      "fuse"
    ];
  };

  programs.dconf.enable = true;
  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    wl-clipboard
    uv
  ];

  nixpkgs.config.allowUnfree = true;

  nix.optimise.automatic = true;
  nix.optimise.dates = ["03:45"];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  nix.settings = {
    max-jobs = "auto";
    http-connections = 32; # connections per substituter
    max-substitution-jobs = 32; # parallel substitution fetches (Nix 2.16+)
    experimental-features = ["nix-command flakes"];
  };

  environment.localBinInPath = true;
}
