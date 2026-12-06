{ lib, ... }:
{
  # Server role: unattended, internet-facing defaults.
  # Everything uses mkDefault so a single host can override it.

  my.notify.enable = lib.mkDefault true;

  my.security.fail2ban.enable = lib.mkDefault true;
  my.security.abuseipdb.report.enable = lib.mkDefault true;
  my.security.abuseipdb.blocklist.enable = lib.mkDefault true;

  my.server.openssh.enable = lib.mkDefault true;
  my.server.autoUpgrade = {
    enable = lib.mkDefault true;
    allowReboot = lib.mkDefault true;
  };
}
