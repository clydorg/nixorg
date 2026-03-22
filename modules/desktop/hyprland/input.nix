{
  config,
  lib,
  pkgs,
  ...
}:
{
  wayland.windowManager.hyprland.settings = {
    input = lib.mkDefault {
      kb_layout = "us";
      kb_options = "compose:caps";

      follow_mouse = 1;

      sensitivity = 0;

      touchpad = {
        natural_scroll = false;
        clickfinger_behavior = true;
      };
    };

    cursor = {
      inactive_timeout = 3;
    };

    gesture = [
      "3, horizontal, workspace"
      "4, swipe, resize"
      "3, pinchout, float, float"
      "4, pinchout, float, float"
      "3, pinchin, float, tile"
      "4, pinchin, float, tile"
      "3, swipe, mod: SUPER, move"
    ];
  };
}
