{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.reverseProxy;
  testPageFile = ./html/random.html;
  webroot = pkgs.runCommand "nginx-test-page" { } ''
    mkdir -p $out
    substitute ${testPageFile} $out/index.html \
      --replace-fail "{{HOSTNAME}}" "${config.networking.hostName}"
  '';
in
{
  config = lib.mkIf (cfg.enable && cfg.testPage.enable) {
    services.nginx.virtualHosts.${cfg.domain} = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;
      http3 = true;
      quic = true;
      extraConfig = ''
        add_header Alt-Svc 'h3=":443"; ma=86400' always;
      '';
      locations."/" = {
        root = webroot;
        index = "index.html";
        extraConfig = ''
          limit_req zone=general burst=20 nodelay;
        '';
      };
    };
  };
}
