{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.omarchy;
in
{
  imports = [
    ./autostart.nix
    ./bindings.nix
    ./envs.nix
    ./input.nix
    ./looknfeel.nix
    ./windows.nix
  ];

  wayland.windowManager.hyprland.settings = {
    "$terminal" = lib.mkDefault "ghostty";
    "$fileManager" = lib.mkDefault "$terminal -e lf";
    "$browser" = lib.mkDefault "brave --new-window --ozone-platform=wayland --enable-features=TouchpadOverscrollHistoryNavigation";
    "$music" = lib.mkDefault "spotify";
    "$passwordManager" = lib.mkDefault "keepassxc";
    "$messenger" = lib.mkDefault "signal-desktop";
    "$webapp" = lib.mkDefault "$browser --app";

    monitor = cfg.monitors;
  };
}
