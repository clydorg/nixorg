{
  config,
  pkgs,
  ...
}:
{
  wayland.windowManager.hyprland.settings = {
    exec-once = [
      "bash -c 'wl-paste --watch cliphist store &'"
      "easyeffects --gapplication-service"
      "nextcloud"
    ];
  };
}
