{ pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
    package = pkgs.docker_29;
    liveRestore = false;
  };

  environment.systemPackages = with pkgs; [
    lazydocker
  ];
}
