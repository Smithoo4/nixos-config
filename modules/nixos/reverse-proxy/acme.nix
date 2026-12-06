{
  config,
  lib,
  self,
  ...
}:
{
  config = lib.mkIf config.my.reverseProxy.enable {
    # Sops secrets
    sops.secrets.duckdns-token.sopsFile = "${self}/secrets/reverse-proxy.yaml";

    sops.templates."acme-duckdns-env" = {
      content = ''
        DUCKDNS_TOKEN=${config.sops.placeholder.duckdns-token}
      '';
    };

    # ACME — DNS-01 via DuckDNS (lego)
    security.acme = {
      acceptTerms = true;
      defaults = {
        email = "smith_oo4@shaw.ca";
        # Staging for testing — comment out for production
        # server = "https://acme-staging-v02.api.letsencrypt.org/directory";
        dnsProvider = "duckdns";
        dnsResolver = "8.8.8.8:53,1.1.1.1:53";
        environmentFile = config.sops.templates."acme-duckdns-env".path;
      };
    };

    # Email root if any certificate renewal fails
    systemd.services = lib.mapAttrs' (
      cert: _:
      lib.nameValuePair "acme-order-renew-${cert}" {
        unitConfig.OnFailure = lib.mkIf config.my.notify.enable [ "notify-failure@%n.service" ];
      }
    ) config.security.acme.certs;
  };
}
