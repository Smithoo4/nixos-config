{ self, ... }:
{
  # System
  networking.hostName = "fiveohm";
  time.timeZone = "America/Toronto";
  i18n.defaultLocale = "en_CA.UTF-8";
  nixpkgs.hostPlatform = "aarch64-linux";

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

  # Bootloader (UEFI — Oracle ARM A1)
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # Oracle Cloud (OCI)
  # Force predictable interface name (eth0) regardless of kernel enumeration order
  boot.kernelParams = [ "net.ifnames=0" ];

  # Set nameservers explicitly — DHCP-provided DNS is unreliable on NixOS VPS installs
  networking.nameservers = [
    "149.112.121.10"
    "149.112.122.10"
  ];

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
