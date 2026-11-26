{ inputs, config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    inputs.nixos-hardware.nixosModules.lenovo-thinkpad-t550
    inputs.home-manager.nixosModules.home-manager
  ];

  # ---------- Hardware ----------
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  # ---------- Nix ----------
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    connect-timeout = 30;
    max-silent-time = 1200;
  };

  systemd.services.nix-daemon.environment = {
    NIX_CURL_FLAGS = "-4";
  };

  # ---------- Boot ----------
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ---------- Networking ----------
  networking.hostName = "nixos";
  networking = {
    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
    };
    nameservers = [ "8.8.8.8" "1.1.1.1" ];
  };
  services.resolved.enable = true;

  # ---------- Locale ----------
  time.timeZone = "Australia/Perth";
  i18n.defaultLocale = "en_AU.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_AU.UTF-8";
    LC_IDENTIFICATION = "en_AU.UTF-8";
    LC_MEASUREMENT = "en_AU.UTF-8";
    LC_MONETARY = "en_AU.UTF-8";
    LC_NAME = "en_AU.UTF-8";
    LC_NUMERIC = "en_AU.UTF-8";
    LC_PAPER = "en_AU.UTF-8";
    LC_TELEPHONE = "en_AU.UTF-8";
    LC_TIME = "en_AU.UTF-8";
  };

  # ---------- Display / Desktop ----------
  services.xserver.enable = true;
  services.xserver.xkb = {
    layout = "au";
    variant = "";
  };

  # Keep KDE Plasma as backup session
  services.desktopManager.plasma6.enable = true;

  # ---------- Login Manager (Hyprland-centric) ----------
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = ''
          ${pkgs.tuigreet}/bin/tuigreet \
            --time \
            --remember \
            --remember-user-session \
            --asterisks \
            --user-menu \
            --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions \
            --xsessions ${config.services.displayManager.sessionData.desktops}/share/xsessions \
            --power-shutdown "systemctl poweroff" \
            --power-reboot "systemctl reboot"
        '';
        user = "greeter";
      };
    };
  };

  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal";
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };

  # Hyprland (main)
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  # ---------- Audio ----------
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # ---------- Portals ----------
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-hyprland
      kdePackages.xdg-desktop-portal-kde
    ];
    config = {
      common.default = [ "gtk" ];
      hyprland.default = [ "hyprland" "gtk" ];
    };
  };

  # ---------- Important environment ----------
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
  };

  # ---------- System packages ----------
  environment.systemPackages = with pkgs; [
    kitty
    wofi
    waybar
    mako
    hyprpaper
    hyprpicker
    hyprpolkitagent
    grim
    slurp
    grimblast
    wl-clipboard
    cliphist
    brightnessctl
    playerctl
    pavucontrol
    nautilus
    networkmanagerapplet
    libnotify
    tuigreet
  ];

  # ---------- Fonts ----------
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    font-awesome
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
  ];

  # ---------- Users ----------
  users.users.anon = {
    isNormalUser = true;
    description = "anon";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # ---------- Home Manager ----------
  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    users.anon = import ./home.nix;
  };

  # ---------- Other ----------
  services.printing.enable = true;
  nixpkgs.config.allowUnfree = true;

  programs.steam.enable = true;
  programs.git = {
    enable = true;
    lfs.enable = true;
  };

  programs.dconf.enable = true;
  services.gnome.gnome-keyring.enable = true;

  system.stateVersion = "24.11";
}
