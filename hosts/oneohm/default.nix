{ self, ... }:
{
  # System
  networking.hostName = "oneohm";
  time.timeZone = "America/Edmonton";
  i18n.defaultLocale = "en_CA.UTF-8";
  nixpkgs.hostPlatform = "x86_64-linux";

  imports = [
    # Hardware
    ./hardware-configuration.nix
    ./disko.nix

    # Services
    "${self}/modules/reverse-proxy"
  ];

  # Bootloader (UEFI)
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # Services
  my.reverseProxy.enable = true;

  # Set once at install time. Do NOT change after first boot.
  system.stateVersion = "25.11";
}
