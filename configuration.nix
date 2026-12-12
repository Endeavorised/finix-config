{
  config,
  modules,
  pkgs,
  ...
}:

{
  imports = with modules; [
    # WARN: Check out the comments in this file too.
    ./hardware-configuration.nix
    ./modules/packages.nix
    ./modules/imports.nix
    ./modules/sp.nix
    ./modules/niri.nix
  ];

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  finit.runlevel = 3;

  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "end";

  time.timeZone = "Europe/Zagreb";

  users.users."end" = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    passwordFile = "${./pass.txt}";
    packages = with pkgs; [ ];
  };
}
