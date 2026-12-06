{
  imports = [ ../../modules/home/core.nix ];

  # Git identity
  programs.git.settings.user = {
    name = "smithoo4";
    email = "13087392+Smithoo4@users.noreply.github.com";
  };

  home.stateVersion = "25.11";
}
