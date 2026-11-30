{ config, lib, ... }:
let
  cfg = config.my.security.fail2ban;
in
{
  options.my.security.fail2ban = {
    enable = lib.mkEnableOption "fail2ban with incremental ban times";

    ignoreIP = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [
        "127.0.0.1/8"
        "::1"
      ];
      description = "Addresses and networks that fail2ban never bans.";
    };
  };

  config = lib.mkIf cfg.enable {
    ## fail2ban — SSH protection is pre-configured by NixOS.
    services.fail2ban = {
      enable = true;
      bantime = "24h";
      bantime-increment = {
        enable = true;
        multipliers = "1 2 4 8 16 32 64";
        maxtime = "168h";
        overalljails = true;
      };
      ignoreIP = cfg.ignoreIP;
    };

    systemd.services.fail2ban.unitConfig.OnFailure = lib.mkIf config.my.notify.enable [
      "notify-failure@%n.service"
    ];
  };
}

# Check fail2ban is running and SSH jail is active
# sudo fail2ban-client status
# sudo fail2ban-client status sshd

# Check the nftables rules were created
# sudo nft list sets inet f2b-table

# Watch bans in real time
# journalctl -u fail2ban -f
