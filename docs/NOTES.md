# Notes on individual packages

Details for some formulae and casks.

[Back to the README](../README.md)

## FluxVM is no longer distributed through Homebrew

The `fluxvm` formula and the prebuilt macOS packages were withdrawn after FluxVM 0.4.21, so `brew install zyvorai/tap/fluxvm` no longer works. On a Mac, use one of these instead:

- **Build from source:** follow the [quickstart on a Mac](https://github.com/zyvorai/zyvor-fluxvm#quickstart-on-a-mac).
- **FluxVM for Mac:** a signed and notarized menu-bar app with a 30-day trial. [Version 0.1.0](https://github.com/zyvorai/zyvor-fluxvm/releases/tag/mac-v0.1.0) bundles engine 0.4.21 and needs macOS 27 or later.

Already installed with Homebrew? That install gets no more updates. [Install on a Mac with Homebrew](https://github.com/zyvorai/zyvor-fluxvm/blob/main/docs/install-macos.md) is kept as a reference for it.

The Elvora formula's install message still suggests `brew install zyvorai/tap/fluxvm`; use one of the options above instead.

## Elvora

The formula installs `elvora-agent` and `elvoractl` on your PATH and `elvora-fluxvm-runner` under `$(brew --prefix elvora)/libexec`. The cask installs the menu-bar app. Licensing: [LICENSING](https://github.com/zyvorai/elvora/blob/main/LICENSING.md).

## MACORA

The cask also puts the `macora` command line tool on your PATH, so install the cask or the formula, not both.

```bash
macora diagnose               # why is my network slow?
macora en0                    # one interface, explained
```

## TERYON

The cask also puts the `teryon` command line tool on your PATH. Run `teryon setup` for a guided first run.

## Gryvia

The app includes the agent and control plane. [Start here](https://zyvorai.github.io/gryvia-apple/start/).
