{ self, ... }:
{
  sops.defaultSopsFile = "${self}/secrets/common.yaml";
  sops.defaultSopsFormat = "yaml";
  sops.age.keyFile = "/var/lib/sops-nix/key.txt";
}
