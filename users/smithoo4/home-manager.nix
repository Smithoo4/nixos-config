{ pkgs, ... }:
{
  # User Packages
  home.packages = with pkgs; [
    sops
    age
    htop
    tree
    wget
    dig
    openssl
  ];

  # Git
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "smithoo4";
        email = "13087392+Smithoo4@users.noreply.github.com";
      };
      init.defaultBranch = "main";
    };
  };

  home.stateVersion = "25.11";
}
