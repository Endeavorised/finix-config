{
  pkgs,
  ...
}:

let
  # System-wide default niri config. Users can override with ~/.config/niri/config.kdl
  niriConfig = pkgs.writeText "niri-config.kdl" ''
    // System default niri config for this host.
    // User override: ~/.config/niri/config.kdl

    input {
        keyboard {
            xkb {
                // layout "us"
            }
        }

        touchpad {
            tap
            natural-scroll
        }
    }

    // Monitors (detected on this machine):
    //   HDMI-A-1 = AOC      (connected)
    //   HDMI-A-2 = Samsung  (connected)
    output "HDMI-A-1" {
        transform "270"
    }

    output "HDMI-A-2" {
        transform "normal"
    }

    layout {
        gaps 8
        border {
            width 2
        }
    }

    prefer-no-csd

    // Autostart common desktop helpers
    spawn-at-startup "${pkgs.mako}/bin/mako"
    spawn-at-startup "${pkgs.waybar}/bin/waybar"
    spawn-at-startup "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1"
    spawn-at-startup "${pkgs.xwayland-satellite}/bin/xwayland-satellite"

    binds {
        Mod+Return { spawn "${pkgs.alacritty}/bin/alacritty"; }
        Mod+D { spawn "${pkgs.fuzzel}/bin/fuzzel"; }
        Mod+Q { close-window; }
        Mod+Shift+E { quit; }

        Mod+Left { focus-column-left; }
        Mod+Right { focus-column-right; }
        Mod+Up { focus-window-up; }
        Mod+Down { focus-window-down; }

        Mod+Shift+Left { move-column-left; }
        Mod+Shift+Right { move-column-right; }
        Mod+Shift+Up { move-window-up; }
        Mod+Shift+Down { move-window-down; }

        Mod+1 { focus-workspace 1; }
        Mod+2 { focus-workspace 2; }
        Mod+3 { focus-workspace 3; }
        Mod+4 { focus-workspace 4; }
        Mod+5 { focus-workspace 5; }
        Mod+Shift+1 { move-column-to-workspace 1; }
        Mod+Shift+2 { move-column-to-workspace 2; }
        Mod+Shift+3 { move-column-to-workspace 3; }
        Mod+Shift+4 { move-column-to-workspace 4; }
        Mod+Shift+5 { move-column-to-workspace 5; }

        Mod+F { maximize-column; }
        Mod+Shift+Space { toggle-window-floating; }
        Print { screenshot; }
    }
  '';
in
{
  # Enable niri compositor (Finix module provides session package + dbus session launch)
  programs.niri.enable = true;

  # Xwayland support for X11 apps under niri
  programs.xwayland-satellite.enable = true;

  # Core Wayland/session services
  hardware.graphics.enable = true;
  services = {
    dbus.enable = true;
    seatd.enable = true;
    elogind.enable = true;
    polkit.enable = true;
    # mdevd is already enabled in this host config; keep it as the device manager.
    mdevd.enable = true;
  };

  # Portals for screen sharing / file pickers / settings integration
  xdg.portal = {
    enable = true;
    portals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
    ];
  };

  # Useful defaults for desktop use
  fonts.enableDefaultPackages = true;

  environment.variables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
  };

  # Install niri config + common desktop packages
  environment.etc."niri/config.kdl".source = niriConfig;
  environment.systemPackages = with pkgs; [
    alacritty
    fuzzel
    waybar
    mako
    libnotify
    wl-clipboard
    grim
    slurp
    polkit_gnome
    xdg-utils
    brightnessctl
    pavucontrol
  ];

  # Allow the main user to use the seat/input/video devices
  users.users."end".extraGroups = [
    "wheel"
    "seat"
    "video"
    "input"
  ];
}
