{
  imports = [
    ./openssh.nix
    ./auto-upgrade.nix
    ./fail2ban.nix
    ./abuseipdb-blocklist.nix
    ./abuseipdb-report.nix
  ];
}
