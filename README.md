<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/social/homebrew-tap-banner-dark.png">
  <img src="docs/social/homebrew-tap-banner-light.png" width="840" alt="The Zyvor Homebrew tap: install Zyvor tools with Homebrew.">
</picture>

[![License: Zyvor Production Licence v2.0](https://img.shields.io/badge/license-Zyvor_Production_Licence_v2.0-0071e3)](LICENSE)

[Quickstart](#quickstart) &nbsp;·&nbsp; [Packages](#what-you-get) &nbsp;·&nbsp; [Notes](docs/NOTES.md)

</div>

## Quickstart

```bash
brew tap zyvorai/tap
brew install --cask zyvorai/tap/clipsense
```

Pick any package from the table. All are for Apple silicon.

## What you get

| Package | Install | What it does | macOS |
|---|---|---|---|
| [Agent Sandboxes](https://zyvorai.github.io/agent-sandboxes/) | `brew install --cask zyvorai/tap/agent-sandboxes` | Run a coding agent in a disposable VM, review the diff, keep or discard. | 27 or later |
| [ClipSense](https://zyvorai.github.io/clipsense/) | `brew install --cask zyvorai/tap/clipsense` | Clipboard manager that redacts, pretty-prints and decodes what you copy. | 27 or later |
| [Elvora](https://zyvorai.github.io/elvora/) | `brew install --cask zyvorai/tap/elvora` | Menu-bar companion for the Apple infrastructure cloud. | 14 or later |
| [Elvora CLI and agent](https://zyvorai.github.io/elvora/) | `brew install zyvorai/tap/elvora` | Fleet agent, `elvoractl` and the FluxVM runner. | 14 or later |
| [Focus Profiles](https://zyvorai.github.io/focus/) | `brew install --cask zyvorai/tap/focus-profiles` | One hotkey switches windows, terminals, tabs, VPN and kube context. | 27 or later |
| [Gryvia](https://zyvorai.github.io/gryvia-apple/) | `brew install --cask zyvorai/tap/gryvia` | Schedule AI workloads across Apple silicon Macs by memory budget. | 15 or later |
| [MACORA](https://zyvorai.github.io/zyvor-macora/) | `brew install --cask zyvorai/tap/macora` | Explains your Mac's network and diagnoses why it is slow. | 14 or later |
| [MACORA CLI](https://zyvorai.github.io/zyvor-macora/) | `brew install zyvorai/tap/macora` | The `macora` command line tool alone. | 14 or later |
| [Nivora](https://zyvorai.github.io/nivora/) | `brew install --cask zyvorai/tap/nivora` | Shows which app talks to what, over which network. | 15 or later |
| [Port Dashboard](https://zyvorai.github.io/port-dashboard/) | `brew install --cask zyvorai/tap/port-dashboard` | Lists listening ports and safely stops their processes. See the note below. | 27 or later |
| [TERYON](https://zyvorai.github.io/teryon/) | `brew install --cask zyvorai/tap/teryon` | Persistent remote shells over OpenSSH. | See project page |
| [Velora](https://zyvorai.github.io/velora/) | `brew install --cask zyvorai/tap/velora` | VMs, MLX models and Kubernetes on your Mac. | 26 or later |
| [Work Journal](https://zyvorai.github.io/work-journal/) | `brew install --cask zyvorai/tap/work-journal` | On-device work log of app time and file activity. | 27 or later |
| [Zyvor Capture](https://zyvorai.github.io/capture/) | `brew install --cask zyvorai/tap/zyvor-capture` | Screen recorder, screenshot and video editor. | 27 or later |

**Port Dashboard:** the cask's checksum does not match the file on the 1.0.0 release, so `brew install` fails for now. Download it from its [releases page](https://github.com/zyvorai/port-dashboard/releases/latest) instead.

Each app has its own licence, price and trial terms; see its project page. Installing through this tap does not grant a licence to the software.

## Documentation

| Topic | Pages |
|---|---|
| Package notes, including FluxVM | [Notes](docs/NOTES.md) |
| Licence of this tap | [LICENSE](LICENSE) · [Free Use Addendum](FREE-USE-ADDENDUM.md) |

## Licence

**Free, with no order** ([Zyvor Homebrew Tap Free Use Addendum](FREE-USE-ADDENDUM.md)): evaluate on any number of nodes for 60 days (no production use), or run up to 3 nodes, production included. This applies where other text here says a paid order is needed.

This tap (the formula and cask definitions) is under the Zyvor Production Licence v2.0, see [LICENSE](LICENSE). The software each entry installs has its own licence. Under the [Free Use Addendum](FREE-USE-ADDENDUM.md), evaluation is free for 60 days on any number of nodes (no production use), and use on up to 3 nodes for your own internal operations, production included, is free; beyond that a paid Order is needed.

## Issues

Report bugs or cask update requests at https://github.com/zyvorai/homebrew-tap/issues
