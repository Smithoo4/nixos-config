{
  imports = [
    ./openssh.nix
    ./msmtp.nix
    ./notify-failure.nix
    ./auto-upgrade.nix
    ./fail2ban.nix
    ./abuseipdb-blocklist.nix
    ./abuseipdb-report.nix
  ];
}
