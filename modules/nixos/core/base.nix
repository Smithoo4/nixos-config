{ lib, pkgs, ... }:
{
  # Locale (hosts set their own time zone)
  i18n.defaultLocale = lib.mkDefault "en_CA.UTF-8";

  # zram
  zramSwap.enable = true;

  # Users
  users.mutableUsers = false;

  # Only wheel members can run sudo
  security.sudo.execWheelOnly = true;

  # Firewall
  networking.firewall.enable = true;
  networking.nftables.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true; # kept for future use

  # Packages
  environment.systemPackages = with pkgs; [
    git
  ];
}
