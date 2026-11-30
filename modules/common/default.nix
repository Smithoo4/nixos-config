{
  pkgs,
  self,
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

  # Notifications
  my.notify.enable = true;

  # Security
  my.security.fail2ban = {
    enable = true;
    ignoreIP = [
      "127.0.0.1/8"
      "::1"
      "192.168.0.0/24"
    ];
  };
  my.security.abuseipdb.report.enable = true;

  # Server
  my.server.openssh = {
    enable = true;
    allowUsers = [ "smithoo4" ];
  };
  my.server.autoUpgrade = {
    enable = true;
    allowReboot = true;
  };
  my.security.abuseipdb.blocklist.enable = true;

}
