{ config, ... }:
{
  # Secrets
  sops.secrets.smithoo4-password = {
    sopsFile = ./secrets.yaml;
    neededForUsers = true;
  };

  # User
  users.users.smithoo4 = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    hashedPasswordFile = config.sops.secrets.smithoo4-password.path;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMpbgg2fUmjFNcQ/ByytJKnYZYpl8kOcocbK8vAl/8Yq smithoo4@workstation"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKlUTJNftUHaXItYUtlCawEHUd5HA9uUYhRW8LaFknW5 huiyi@ultramarine"
    ];
  };

  # SSH access for this user (applies only on hosts that run sshd)
  my.server.openssh.allowUsers = [ "smithoo4" ];

  # Home-manager
  home-manager.users.smithoo4 = import ./home.nix;
}
