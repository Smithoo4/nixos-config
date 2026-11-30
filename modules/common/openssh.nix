{ config, lib, ... }:
let
  cfg = config.my.server.openssh;
in
{
  options.my.server.openssh = {
    enable = lib.mkEnableOption "OpenSSH server with key-only authentication";
    allowUsers = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Users allowed to log in over SSH. Empty means no AllowUsers restriction.";
    };
  };

  config = lib.mkIf cfg.enable {
    # OpenSSH
    services.openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        AllowUsers = lib.mkIf (cfg.allowUsers != [ ]) cfg.allowUsers;
      };
    };
  };
}
