{ inputs, pkgs, ... }:
{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    portalPackage = pkgs.xdg-desktop-portal-hyprland;
  };

  home-manager.sharedModules = [
    {
      imports = [ ./hyprland/configuration.nix ];
      wayland.windowManager.hyprland = {
        enable = true;
        package = inputs.hyprland.packages.${pkgs.system}.hyprland;
        plugins = [ ];
      };
      services.hyprpolkitagent.enable = true;
    }
  ];
}
