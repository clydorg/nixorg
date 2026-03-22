{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.caskaydia-mono
  ];

  home-manager.sharedModules = [
    {
      fonts.fontconfig = {
        enable = true;
        defaultFonts = {
          serif = [ "Noto Serif" ];
          sansSerif = [ "Noto Sans" ];
          monospace = [
            "ComicCodeLigatures Nerd Font"
            "Caskaydia Mono Nerd Font"
          ];
        };
      };
    }
  ];
}
