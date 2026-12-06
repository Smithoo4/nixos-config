{
  config,
  lib,
  pkgs,
  self,
  ...
}:
{
  options.my.security.abuseipdb.report.enable =
    lib.mkEnableOption "reporting banned IPs to AbuseIPDB (fail2ban action)";

  config = lib.mkIf config.my.security.abuseipdb.report.enable {
    assertions = [
      {
        assertion = config.my.security.fail2ban.enable;
        message = "my.security.abuseipdb.report requires my.security.fail2ban.enable";
      }
    ];

    sops.secrets.abuseipdb-apikey.sopsFile = "${self}/secrets/server.yaml";

    environment.etc."fail2ban/action.d/abuseipdb-nixos.conf".text = ''
      [Definition]
      norestored = 1

      actionban = APIKEY=$(${pkgs.coreutils}/bin/cat ${config.sops.secrets.abuseipdb-apikey.path}) && \
                  lgm=$(${pkgs.coreutils}/bin/printf '%%.1000s\n...' "<matches>") && \
                  ${pkgs.curl}/bin/curl --fail --tlsv1.2 -sSo /dev/null \
                    'https://api.abuseipdb.com/api/v2/report' \
                    -H 'Accept: application/json' \
                    -H "Key: $APIKEY" \
                    --data-urlencode "comment=$lgm" \
                    --data-urlencode 'ip=<ip>' \
                    --data 'categories=<abuseipdb_category>'

      actionstart =
      actionstop =
      actioncheck =
      actionunban =

      [Init]
      abuseipdb_category = 18
    '';

    # Categories: 18 = Brute-Force, 22 = SSH
    services.fail2ban.jails.sshd.settings = {
      action = ''
        %(action_)s
                       abuseipdb-nixos[abuseipdb_category="18,22"]'';
    };
  };
}
