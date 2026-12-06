{ config, lib, ... }:
let
  cfg = config.my.reverseProxy;
in
{
  imports = [
    ./acme.nix
    ./nginx.nix
    ./test-page.nix
    ./fail2ban.nix
  ];

  options.my.reverseProxy = {
    enable = lib.mkEnableOption "Angie reverse proxy with DuckDNS ACME certificates";

    domain = lib.mkOption {
      type = lib.types.str;
      default = "${config.networking.hostName}.duckdns.org";
      description = "Primary FQDN served by the reverse proxy.";
    };

    testPage.enable = lib.mkEnableOption "the hostname test page on the primary domain" // {
      default = true;
    };
  };

  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = config.my.security.fail2ban.enable;
        message = "my.reverseProxy requires my.security.fail2ban.enable";
      }
      {
        assertion = config.my.security.abuseipdb.report.enable;
        message = "my.reverseProxy jails use the abuseipdb-nixos action, which requires my.security.abuseipdb.report.enable";
      }
    ];
  };
}
