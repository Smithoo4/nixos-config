{ pkgs, ... }:
{
  # Shared CLI tools
  home.packages = with pkgs; [
    sops
    age
    htop
    tree
    wget
    dig
    openssl
  ];

  # Git (identity is set per user)
  programs.git = {
    enable = true;
    settings.init.defaultBranch = "main";
  };
}
