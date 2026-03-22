{
  config,
  pkgs,
  ...
}:
let
  cfg = config.omarchy;
in
{
  wayland.windowManager.hyprland.settings = {
    bind =
      cfg.quick_app_bindings
      ++ [
        "SUPER SHIFT, SPACE, exec, pkill -SIGUSR1 waybar"

        "SUPER, Q, killactive,"

        "SUPER, ESCAPE, exec, hyprlock"
        "SUPER SHIFT, ESCAPE, exit,"
        "SUPER CTRL, ESCAPE, exec, reboot"
        "SUPER SHIFT CTRL, ESCAPE, exec, systemctl poweroff"

        "SUPER, O, togglesplit, # dwindle"
        "SUPER, P, pseudo, # dwindle"
        "SUPER, T, togglefloating,"
        "SUPER, F, fullscreen, 0"
        "SUPER ALT, F, fullscreen, 1"

        "SUPER, H, movefocus, l"
        "SUPER, L, movefocus, r"
        "SUPER, K, movefocus, u"
        "SUPER, J, movefocus, d"

        "SUPER, 1, workspace, 1"
        "SUPER, 2, workspace, 2"
        "SUPER, 3, workspace, 3"
        "SUPER, 4, workspace, 4"
        "SUPER, 5, workspace, 5"
        "SUPER, 6, workspace, 6"
        "SUPER, 7, workspace, 7"
        "SUPER, 8, workspace, 8"
        "SUPER, 9, workspace, 9"
        "SUPER, 0, workspace, 10"

        "SUPER, comma, workspace, -1"
        "SUPER, period, workspace, +1"

        "SUPER SHIFT, 1, movetoworkspace, 1"
        "SUPER SHIFT, 2, movetoworkspace, 2"
        "SUPER SHIFT, 3, movetoworkspace, 3"
        "SUPER SHIFT, 4, movetoworkspace, 4"
        "SUPER SHIFT, 5, movetoworkspace, 5"
        "SUPER SHIFT, 6, movetoworkspace, 6"
        "SUPER SHIFT, 7, movetoworkspace, 7"
        "SUPER SHIFT, 8, movetoworkspace, 8"
        "SUPER SHIFT, 9, movetoworkspace, 9"
        "SUPER SHIFT, 0, movetoworkspace, 10"

        "CTRL SUPER, H, layoutmsg, colresize all 0.333"
        "CTRL SUPER, L, layoutmsg, colresize all 0.5"

        "SUPER ALT, H, swapwindow, l"
        "SUPER ALT, L, swapwindow, r"
        "SUPER ALT, K, swapwindow, u"
        "SUPER ALT, J, swapwindow, d"

        "SUPER SHIFT, H, resizeactive, -100 0"
        "SUPER SHIFT, L, resizeactive, 100 0"
        "SUPER SHIFT, K, resizeactive, 0 -100"
        "SUPER SHIFT, J, resizeactive, 0 100"

        "SUPER, mouse_down, workspace, e+1"
        "SUPER, mouse_up, workspace, e-1"

        "CTRL, F1, exec, ~/.local/share/omarchy/bin/apple-display-brightness -5000"
        "CTRL, F2, exec, ~/.local/share/omarchy/bin/apple-display-brightness +5000"
        "SHIFT CTRL, F2, exec, ~/.local/share/omarchy/bin/apple-display-brightness +60000"

        "SUPER, S, togglespecialworkspace, magic"
        "SUPER SHIFT, S, movetoworkspace, special:magic"

        ", PRINT, exec, hyprshot -m region"
        "SHIFT, PRINT, exec, hyprshot -m window"
        "CTRL, PRINT, exec, hyprshot -m output"

        "SUPER, PRINT, exec, hyprpicker -a"

        "CTRL SUPER, V, exec, ghostty --class clipse -e clipse"
      ];

    bindm = [
      "SUPER, mouse:272, movewindow"
      "SUPER, mouse:273, resizewindow"
    ];

    bindel = [
      ",XF86AudioRaiseVolume, exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
      ",XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
      ",XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
      ",XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
      ",XF86MonBrightnessUp, exec, brightnessctl set 655+"
      ",XF86MonBrightnessDown, exec, brightnessctl set 655-"
    ];

    bindl = [
      ", XF86AudioNext, exec, playerctl next"
      ", XF86AudioPause, exec, playerctl play-pause"
      ", XF86AudioPlay, exec, playerctl play-pause"
      ", XF86AudioPrev, exec, playerctl previous"
    ];
  };
}
