{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
let
  packages = import ./packages.nix {
    inherit pkgs lib;
    exclude_packages = config.omarchy.exclude_packages;
  };
in
{
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./fonts.nix
    ./greeter.nix
    ./hyprland.nix
    ./power.nix
    ./printing.nix
  ];

  options.omarchy = (import ./options.nix lib).omarchyOptions;

  config = {
    nixpkgs.config.allowUnfree = true;
    networking.networkmanager.enable = true;
    programs.direnv.enable = true;

    environment.systemPackages = packages.systemPackages;

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.extraSpecialArgs = { inherit inputs; };
    home-manager.sharedModules =
      let
        themes = import ./themes.nix;
      in
      [
        inputs.nix-colors.homeManagerModules.default

        # Propagate omarchy options and config into home-manager context
        (
          {
            config,
            lib,
            pkgs,
            osConfig ? { },
            ...
          }:
          let
            isGenerated =
              config.omarchy.theme == "generated_light" || config.omarchy.theme == "generated_dark";
            selectedTheme = if isGenerated then null else themes.${config.omarchy.theme};
            generatedColorScheme =
              if isGenerated then
                (inputs.nix-colors.lib.contrib { inherit pkgs; }).colorSchemeFromPicture {
                  path = config.omarchy.theme_overrides.wallpaper_path;
                  variant = if config.omarchy.theme == "generated_light" then "light" else "dark";
                }
              else
                null;
          in
          {
            options.omarchy = (import ./options.nix lib).omarchyOptions;

            config = lib.mkMerge [
              (lib.mkIf (osConfig ? omarchy) { omarchy = osConfig.omarchy; })
              {
                home.packages = packages.homePackages;
                programs.neovim.enable = true;
                colorScheme =
                  if isGenerated then
                    generatedColorScheme
                  else
                    inputs.nix-colors.colorSchemes.${selectedTheme.base16-theme};
              }
            ];
          }
        )

        ./btop.nix
        ./direnv.nix
        ./dms.nix
        ./ghostty.nix
        ./git.nix
        ./hypridle.nix
        ./hyprlock.nix
        ./hyprpaper.nix
        ./mako.nix
        ./vscode.nix
        ./zoxide.nix
      ];
  };
}
