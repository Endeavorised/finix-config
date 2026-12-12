{
 pkgs,
 ...
}:

{
 environment.systemPackages = with pkgs; [
  git
  vim
  helix
  fastfetch
  wget
  iputils
  iproute2
  nixos-rebuild-ng
  curl
  opencode
  firefox
 ];
}
 
