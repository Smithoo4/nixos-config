{
  pkgs,
  self,
  hostname,
  timezone,
  ...
}:
{
  imports = [
    ./openssh.nix
    ./msmtp.nix
    ./notify-failure.nix
    ./auto-upgrade.nix
    ./nix-maintenance.nix
    ./fail2ban.nix
    ./abuseipdb-blocklist.nix
    ./abuseipdb-report.nix
  ];

  # zram
  zramSwap.enable = true;

  # Hostname & locale
  networking.hostName = hostname;
  time.timeZone = timezone;
  i18n.defaultLocale = "en_CA.UTF-8";

  # Sops-nix
  sops.defaultSopsFile = "${self}/secrets/secrets.yaml";
  sops.defaultSopsFormat = "yaml";
  sops.age.keyFile = "/var/lib/sops-nix/key.txt";

  # Users
  users.mutableUsers = false;

  # Home-manager
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  # Nix experimental features
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Nix Download Buffer
  nix.settings.download-buffer-size = 268435456; # 256 MB

  # Only wheel members can use the Nix daemon
  nix.settings.allowed-users = [ "@wheel" ];

  # Flake-only system: remove channels
  nix.channel.enable = false;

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
