{
  # Nix experimental features
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Nix Download Buffer
  nix.settings.download-buffer-size = 268435456; # 256 MB

  # Only wheel members can use the Nix daemon
  nix.settings.allowed-users = [ "@wheel" ];

  # Flake-only system: remove channels
  nix.channel.enable = false;

  # Nix maintenance
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 1w";
  };
  nix.optimise.automatic = true;
}
