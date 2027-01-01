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
      description = "Users allowed to log in over SSH. Set by each user module; empty means no AllowUsers restriction.";
    };
  };

  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = cfg.allowUsers != [ ];
        message = "my.server.openssh requires at least one user in allowUsers (set it in the user module), otherwise sshd accepts any user with a key";
      }
    ];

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
