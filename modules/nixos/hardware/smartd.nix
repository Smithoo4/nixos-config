# Currently not in use: I only have VMs and Pi SD cards running on servers,
# but keeping it for future bare-metal development.
{ config, lib, ... }:
{
  options.my.hardware.smartd.enable = lib.mkEnableOption "S.M.A.R.T. disk monitoring with mail alerts to root";

  config = lib.mkIf config.my.hardware.smartd.enable {
    services.smartd = {
      enable = true;
      defaults.monitored = "-a -o on -S on -W 4,45,50 -s (S/../.././02|L/../../6/03)";
      notifications.mail = {
        enable = true;
        recipient = "root";
      };
    };
  };
}
