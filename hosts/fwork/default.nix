{
  inputs,
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [ ./hardware.nix ];

  boot.kernelPackages = pkgs.linuxPackages_zen;
  boot.kernelParams = [
    "amdgpu.runpm=1"
    "video.use_native_backlight=1"
    "amdgpu.abmlevel=1"
    "amd_pstate=active"
  ];
  boot.kernel.sysctl = {
    "kernel.nmi_watchdog" = 0;
    "kernel.timer_migration" = 1;
  };
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "fwork";

  time.timeZone = "America/New_York";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  users.users.clyd = {
    isNormalUser = true;
    description = "clyd";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.nushell;
  };

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  programs.zsh.enable = true;
  environment.shells = [ pkgs.nushell ];

  services.syncthing = {
    enable = true;
    user = "clyd";
    dataDir = "/home/clyd";
    configDir = "/home/clyd/.config/syncthing";
    openDefaultPorts = true;
  };

  environment.variables.EDITOR = "neovim";

  hardware.framework.enableKmod = lib.mkForce false;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  hardware.fw-fanctrl.enable = true;
  hardware.keyboard.zsa.enable = true;
  powerManagement.enable = true;
  powerManagement.powertop.enable = true;
  services.tailscale.enable = true;
  services.logind.settings.Login.HandlePowerKey = "suspend";

  systemd.timers."fwupd-refresh".enable = false;
  hardware.sensor.iio.enable = false;

  system.stateVersion = "25.05";

  omarchy = {
    full_name = "clyd";
    email_address = "clyd@clyd.org";
    theme = "generated_dark";
    theme_overrides.wallpaper_path = ../../assets/wallpaper/skyline.jpg;
    monitors = [
      "eDP-1, 2880x1920@120, 0x300, 2, vrr, 1"
      "DP-10, 3440x1440@180, auto, 1, vrr, 1"
      "DP-11, 3440x1440@180, auto, 1, vrr, 1"
    ];
  };

  home-manager.users.clyd =
    { lib, ... }:
    {
      home.username = "clyd";
      home.homeDirectory = "/home/clyd";
      home.stateVersion = "25.05";
      programs.home-manager.enable = true;

      omarchy.primary_font = lib.mkForce "ComicCodeLigatures Nerd Font";

      home.sessionPath = [
        "$HOME/.local/bin"
        "$HOME/.nix-profile/bin"
      ];

      home.packages = with pkgs; [
        alacritty
        brave
        bitwarden-desktop
        busybox
        cachix
        chromium
        easyeffects
        firefox
        gamescope
        gcc
        keepassxc
        libreoffice-fresh
        mullvad-browser
        newsboat
        nextcloud-client
        nodejs
        ollama
        prismlauncher
        signal-desktop
        spotify
        thunderbird
        tree-sitter
      ];
    };
}
