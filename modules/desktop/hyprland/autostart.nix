{
  config,
  pkgs,
  ...
}:
{
  wayland.windowManager.hyprland.settings = {
    exec-once = [
      "bash -c 'wl-paste --watch cliphist store &'"
      "systemctl --user start hyprpolkitagent"
      "easyeffects --gapplication-service"
      "nextcloud"
    ];
  };
}
