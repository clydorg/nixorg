{
  pkgs,
  lib,
  exclude_packages ? [ ],
}:
let
  # --- System packages ---

  # Wayland / Hyprland utilities (system-level)
  wayland = with pkgs; [
    brightnessctl
    gnome-themes-extra
    hyprpicker
    hyprshot
    hyprsunset
    pamixer
    pavucontrol
    playerctl
    wlr-randr
  ];

  # Desktop infrastructure (system-level)
  desktop = with pkgs; [
    alejandra
    bibata-cursors
    clipse
    eza
    fzf
    libnotify
    ripgrep
    zoxide
  ];

  # Developer tools (system-level)
  devTools = with pkgs; [
    gcc
    gh
    nodejs
    tree-sitter
  ];

  # Discretionary system packages (can be excluded)
  discretionary =
    with pkgs;
    [
      fastfetch
      ffmpeg
      lazydocker
      lazygit
      vscode
    ]
    ++ lib.optionals (pkgs.system == "x86_64-linux") [
      typora
    ];

  filteredDiscretionary = lib.lists.subtractLists exclude_packages discretionary;

  # --- Home packages ---

  # File management
  fileManagement = with pkgs; [
    file
    ffmpegthumbnailer
    imagemagick
    kdePackages.dolphin
    kitty
    pistol
  ];

  # Browsers
  browsers = with pkgs; [
    brave
    chromium
    firefox
    mullvad-browser
  ];

  # Communication
  communication = with pkgs; [
    signal-desktop
    thunderbird
  ];

  # Media
  media = with pkgs; [
    easyeffects
    spotify
    vlc
  ];

  # Office & productivity
  productivity = with pkgs; [
    libreoffice-fresh
    newsboat
    nextcloud-client
  ];

  # Utilities & misc
  utilities = with pkgs; [
    alacritty
    busybox
    cachix
    gamescope
    keepassxc
    ollama
    prismlauncher
  ];
in
{
  systemPackages = wayland ++ desktop ++ devTools ++ filteredDiscretionary;

  homePackages = fileManagement ++ browsers ++ communication ++ media ++ productivity ++ utilities;
}
