{
  pkgs,
  modules,
  config,
  ...
}:
{
  imports = with modules; [
    nix-daemon
    openssh
    sysklogd
    limine
    sudo
    polkit
    getty
    bash
    dhcpcd
    iwd
    niri
    xwayland-satellite

    # Host modules
    ./fonts.nix
  ];
}
