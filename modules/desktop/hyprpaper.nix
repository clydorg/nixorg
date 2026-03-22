{
  config,
  pkgs,
  ...
}:
let
  selected_wallpaper_path = (import ../../lib/wallpaper.nix config).wallpaper_path;
in
{
  home.file = {
    "box/pix/wallpaper" = {
      source = ../../assets/wallpaper;
      recursive = true;
    };
  };

  services.hyprpaper = {
    enable = true;
    settings = {
      preload = [ selected_wallpaper_path ];
      wallpaper = [ ",${selected_wallpaper_path}" ];
    };
  };
}
