{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 2;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = false;
  networking.firewall.checkReversePath = "loose";


  # Wi-Fi fixes
  boot.extraModprobeConfig = ''
    options iwlwifi bt_coex_active=0 power_save=0 disable_11ax=1 swcrypto=1
    options iwlmvm power_scheme=1
  '';

  boot.kernel.sysctl = {
    "net.core.default_qdisc" = "fq";
    "net.ipv4.tcp_congestion_control" = "bbr";
  };

  # Time and locale
  time.timeZone = "Asia/Tehran";
  i18n.defaultLocale = "en_US.UTF-8";

  # Desktop
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Printing
  services.printing.enable = true;

  # Sound
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # User
  users.users."ixm" = {
    isNormalUser = true;
    description = "mahdi";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [ ];
  };

  # Nix
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  # پاک‌سازی خودکار نسخه‌های قدیمی
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # Fonts
  fonts.packages = with pkgs; [ vazirmatn ];
  fonts.fontconfig.defaultFonts.sansSerif = [ "Vazirmatn" ];
  fonts.fontconfig.defaultFonts.serif = [ "Vazirmatn" ];


  # zsh
  users.users.ixm.shell = pkgs.zsh;
  programs.zsh = {
    enable = true;
    autosuggestions.enable = false;
    syntaxHighlighting.enable = true;
  };


  # Packages
  environment.systemPackages = with pkgs; [
    btop
    vim 
    telegram-desktop
    vlc
    mpv
    fastfetch
    curl
    git
    ghostty
    alacritty
    vscode
    obsidian
    kitty
    gnome-tweaks
    discord
    spotify
    gnome-extension-manager
    xwayland-satellite
    opencode
    opencode-desktop
    gh
    nil
    v2rayn
    fetch
    cava
    tty-clock
    unzip
    p7zip
    gearlever
    rustup

    #
    nix-search-tv
    fzf

  ];

  # Programs
  programs.firefox.enable = true;
  programs.steam.enable = true;
  programs.hyprland.enable = true;
  programs.niri.enable = true;
  programs.throne.enable = true;
  programs.throne.tunMode.enable = true;
  programs.yazi.enable = true;
  programs.nix-ld.enable = true;
  programs.dank-material-shell = {
      enable = true;
      systemd.enable = true;
  };
  programs.neovim.enable = true;
  programs.mango.enable = true;
  programs.starship.enable = true;
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;
  programs.nh = {
      enable = true;
      flake = "/home/ixm/nixos";
  };




  programs.nix-ld.libraries = with pkgs; [ icu fontconfig freetype libGL libx11 libxext libxi libxrender libxtst dbus glib libice libsm libepoxy
  webkitgtk_4_1 gtk3 libsoup_3 gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
  ];

  # Flatpak
  services.flatpak.enable = true;

  system.stateVersion = "26.11";
}
