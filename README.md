# My finix Configuration

## Declarative system configuration for finix, an experimental Nix-based operating system using finit as PID 1.

## Overview

* OS: finix
* Init System: finit
* Seat Manager: seatd
* Device Manager: mdevd
* Window Manager / Compositor: niri

## Repository Structure
```text
finix
├── flake.nix
├── configuration.nix
├── hardware-configuration.nix
├── pass.txt
├── flake.lock
└── modules
    ├── packages.nix
    ├── niri.nix
    ├── imports.nix
    ├── fonts.nix
    └── sp.nix
```


## Notes

* niri.nix was AI-generated.
* fonts.nix was AI-generated.
