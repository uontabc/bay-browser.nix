# bay-browser.nix

[![Nix Build and Cachix](https://github.com/uontabc/bay-browser.nix/actions/workflows/nix-cachix.yml/badge.svg)](https://github.com/uontabc/bay-browser.nix/actions/workflows/nix-cachix.yml)

Native NixOS Flake for [Bay Browser](https://baybrowser.in) ([`krishkalaria12/bay`](https://github.com/krishkalaria12/bay)), automatically checking for new Linux releases daily and pushing prebuilt binaries to `https://uontabc.cachix.org`.

## Features

- Patches the official Linux release tarball natively with `patchelf` (no FHS layer).
- Wraps `bay` with Wayland + Fcitx5 IME flags (`--ozone-platform-hint=auto --enable-wayland-ime --wayland-text-input-version=3`).
- Keeps the bundled Bun `bay-cli` executable pristine and exposes `bay-cli` via Nix's dynamic linker.
- Runs full ELF `ldd` resolution checks, `bay --version`, `bay-cli --version`, and `nixfmt --check` in `nix flake check`.

## Usage

Keep `bay-browser`'s own `nixpkgs` pin (do **not** set `inputs.nixpkgs.follows`) so prebuilt binaries hit `https://uontabc.cachix.org`:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    bay-browser.url = "github:uontabc/bay-browser.nix";
  };

  outputs = { nixpkgs, bay-browser, ... }: {
    # In your NixOS module:
    environment.systemPackages = [
      bay-browser.packages.x86_64-linux.bay-browser
    ];
  };
}
```

Or run directly:

```sh
nix run github:uontabc/bay-browser.nix
```
