{ inputs, ... }:
{
  imports = [ inputs.dankMaterialShell.nixosModules.dank-material-shell ];

  home-manager.sharedModules = [
    {
      imports = [ inputs.dankMaterialShell.homeModules.dank-material-shell ];

      programs.dank-material-shell = {
        enable = true;
        systemd.enable = true;
        enableSystemMonitoring = true;
        enableVPN = true;
        enableDynamicTheming = true;
        enableAudioWavelength = true;
        enableCalendarEvents = true;
      };
    }
  ];
}
