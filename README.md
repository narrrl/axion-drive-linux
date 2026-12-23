# Axion Drive for Linux

The Linux client for [Axion](https://github.com/narrrl/axion), the self-hosted server that speaks
the Proton Drive API. It is the Axion build of
[Proton Drive for Linux](https://github.com/narrrl/proton-drive-linux): the same FUSE mount, CLI
(`pdfs`), desktop app, tray and search launcher, with **Advanced → Server address** on the login
page and `pdfs login --server <url>`. It uses the Axion colours when signed in to an Axion server.

Not affiliated with Proton AG. For Proton Drive, install
[Proton Drive for Linux](https://github.com/narrrl/proton-drive-linux) instead. Both install the
same programs, so a system has one or the other.

## Install

| Distribution | Package |
|---|---|
| Arch Linux | [`axion-drive-linux-bin`](https://aur.archlinux.org/packages/axion-drive-linux-bin) in the AUR: `paru -S axion-drive-linux-bin` |
| Debian, Ubuntu 24.04 or newer | `.deb` from the [latest release](https://github.com/narrrl/axion-drive-linux/releases/latest): `sudo apt install ./axion-drive-linux_*_amd64.deb` |
| Fedora | `.rpm` from the [latest release](https://github.com/narrrl/axion-drive-linux/releases/latest) |
| Any distribution with glibc 2.41 or newer | The AppImage from the [latest release](https://github.com/narrrl/axion-drive-linux/releases/latest); Gear Lever and Haul keep it updated |
| Anything else | The `.tar.gz` from the [latest release](https://github.com/narrrl/axion-drive-linux/releases/latest), installed into your home folder by its `install.sh` |

Everything after installing (signing in, the mount, sync, settings) works as in Proton Drive for
Linux; see its [documentation](https://github.com/narrrl/proton-drive-linux/tree/main/docs).

## What is in this repository

The code lives upstream, behind the `axion` cargo feature. This repository only builds and
releases it:

| Path | What it is |
|---|---|
| `upstream/` | proton-drive-linux as a git submodule, checked out at the release it packs |
| `branding/` | The launcher entries and icon, copied over upstream's by `scripts/apply-branding.sh` |
| `aur/` | The `axion-drive-linux-bin` AUR recipe and the scripts that update and publish it |
| `.github/workflows/follow-upstream.yml` | Releases each new proton-drive-linux release from here, every day |
| `.github/workflows/release.yml` | Builds with `--features pdfs-cli/axion,pdfs-gui/axion`, packages, releases and publishes to the AUR |

Bugs in the client itself go to
[proton-drive-linux's tracker](https://github.com/narrrl/proton-drive-linux/issues); packaging and
branding issues go here.

## Building

```bash
git clone --recurse-submodules https://github.com/narrrl/axion-drive-linux
cd axion-drive-linux/upstream
cargo build --release --locked --features pdfs-cli/axion,pdfs-gui/axion
```

## Releasing

Each release packs the proton-drive-linux release with the same version.

This happens by itself: `.github/workflows/follow-upstream.yml` looks for a new proton-drive-linux release
every day, moves `upstream/` to it, tags it here and starts the release workflow. Start it by hand
to release at once. To release without it:

1. Wait for proton-drive-linux's `vX.Y.Z` release.
2. Move the submodule to it and commit:
   ```bash
   git -C upstream fetch --tags && git -C upstream checkout vX.Y.Z
   git commit -am "chore(release): X.Y.Z"
   ```
3. Push `main`, then tag `vX.Y.Z` and push the tag. The release workflow checks that the tag and
   `upstream/Cargo.toml` agree, builds the packages and the AppImage, creates the GitHub release
   with upstream's changelog section, and publishes `axion-drive-linux-bin` to the AUR.

The workflow needs the secrets `AUR_SSH_PRIVATE_KEY`, and for signed RPMs `GPG_PRIVATE_KEY`,
`GPG_KEY_NAME` and `GPG_PASSPHRASE` in an environment named `rpm signing`.

## License

MIT, like upstream. See [LICENSE](LICENSE).
