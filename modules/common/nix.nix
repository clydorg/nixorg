{ ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" "cgroups" "pipe-operators" ];

  boot.loader.systemd-boot.configurationLimit = 5;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 90d";
  };

  services.resolved.enable = true;
}
