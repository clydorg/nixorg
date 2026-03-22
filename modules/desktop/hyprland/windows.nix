{
  config,
  pkgs,
  ...
}:
{
  wayland.windowManager.hyprland.settings = {
    windowrule = [
      "suppressevent maximize, class:.*"

      "tile, class:^(chromium)$"

      "float, class:^(org.pulseaudio.pavucontrol|blueberry.py)$"

      "float, class:^(steam)$"
      "fullscreen, class:^(com.libretro.RetroArch)$"

      "opacity 1 0.9, class:.*"
      "opacity 1 1, class:^(chromium|google-chrome|google-chrome-unstable)$, title:.*Youtube.*"
      "opacity 1 1, class:^(chromium|google-chrome|google-chrome-unstable)$"
      "opacity 1 1, initialClass:^(chrome-.*-Default)$ # web apps"
      "opacity 1 1, initialClass:^(chrome-youtube.*-Default)$ # Youtube"
      "opacity 1 1, class:^(zoom|vlc|org.kde.kdenlive|com.obsproject.Studio)$"
      "opacity 1 1, class:^(com.libretro.RetroArch|steam)$"
      "opacity 1 1, class:firefox"
      "opacity 1 1, class:chromium-browser"
      "opacity 1 1, class:brave-browser"

      "nofocus,class:^$,title:^$,xwayland:1,floating:1,fullscreen:0,pinned:0"

      "float, class:(clipse)"
      "size 622 652, class:(clipse)"
      "stayfocused, class:(clipse)"
    ];

    layerrule = [
      "blur,wofi"
      "blur,waybar"
      "noanim, ^(quickshell)$"
      "blur, dms:(color-picker|clipboard|spotlight|settings)"
    ];
  };
}
