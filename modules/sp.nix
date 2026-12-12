{
 pkgs,
 modules, 
 config,
 ...
}:
{
 services.nix-daemon = {
  enable = true;
  settings = {
   experimental-features = [
    "nix-command"
    "flakes"
   ];
   trusted-users = [
    "root"
    "@wheel"
   ];
  };
 };

 programs = {
  limine = {
   enable = true;
   settings.editor_enabled = true;
  };
  sudo.enable = true;
  bash.enable = true;
 };

 services = {
  polkit.enable = true;
  sysklogd.enable = true;
  dbus.enable = true;
  mdevd.enable = true;
  dhcpcd.enable = true;
  iwd.enable = true;
  getty.enable = true;
 };
}
