{ config, lib, ... }:
let
  cfg = config.my.server.autoUpgrade;
in
{
  options.my.server.autoUpgrade = {
    enable = lib.mkEnableOption "daily unattended nixos-rebuild from GitHub";
    allowReboot = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Reboot automatically when an upgrade requires it (kernel, initrd, etc.).";
    };
  };

  config = lib.mkIf cfg.enable {
    # Auto upgrade
    system.autoUpgrade = {
      enable = true;
      flake = "github:Smithoo4/nixos-config#${config.networking.hostName}";
      flags = [
        "--no-write-lock-file"
        "-L"
      ];
      dates = "*-*-* 10:00:00 UTC";
      randomizedDelaySec = "5min";
      allowReboot = cfg.allowReboot;
    };

    # Notify root on failure
    systemd.services.nixos-upgrade.unitConfig.OnFailure = lib.mkIf config.my.notify.enable [
      "notify-failure@%n.service"
    ];
  };
}
