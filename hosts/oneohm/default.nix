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

    # Role
    "${self}/roles/server.nix"

    # Users
    "${self}/users/smithoo4"

    # Services
    "${self}/modules/reverse-proxy"
  ];

  # Bootloader (UEFI)
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # Host settings
  my.server.openssh.allowUsers = [ "smithoo4" ];
  my.security.fail2ban.ignoreIP = [
    "127.0.0.1/8"
    "::1"
    "192.168.0.0/24"
  ];
  my.reverseProxy.enable = true;

  # Set once at install time. Do NOT change after first boot.
  system.stateVersion = "25.11";
}
