{ pkgs, ... }:
{
  # TODO: add hardware-configuration.nix when server is provisioned
  # imports = [ ./hardware.nix ];

  nixpkgs.hostPlatform = "x86_64-linux";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "server";

  time.timeZone = "America/New_York";

  users.users.clyd = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.nushell;
  };

  system.stateVersion = "25.05";
}
