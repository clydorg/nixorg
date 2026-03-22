{
  pkgs,
  lib,
  exclude_packages ? [ ],
}:
let
  hyprlandPackages = with pkgs; [
    hyprshot
    hyprpicker
    hyprsunset
    brightnessctl
    pamixer
    playerctl
    gnome-themes-extra
    pavucontrol
  ];

  systemPackages = with pkgs; [
    libnotify
    alejandra
    bibata-cursors
    clipse
    fzf
    zoxide
    ripgrep
    eza
    wlr-randr
  ];

  discretionaryPackages =
    with pkgs;
    [
      lazygit
      lazydocker
      fastfetch
      vlc
      gh
      vscode
      ffmpeg
    ]
    ++ lib.optionals (pkgs.system == "x86_64-linux") [
      typora
    ];

  filteredDiscretionaryPackages = lib.lists.subtractLists exclude_packages discretionaryPackages;
  allSystemPackages = hyprlandPackages ++ systemPackages ++ filteredDiscretionaryPackages;
in
{
  systemPackages = allSystemPackages;

  homePackages = with pkgs; [
    kitty
    pistol
    ffmpegthumbnailer
    imagemagick
    file
    kdePackages.dolphin
  ];
}
