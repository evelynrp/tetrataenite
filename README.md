![tetrataenite logo](tetrataenite.svg)

# tetrataenite &nbsp; [![bluebuild build badge](https://github.com/evelynrp/tetrataenite/actions/workflows/build.yml/badge.svg)](https://github.com/evelynrp/tetrataenite/actions/workflows/build.yml)

tetrataenite is a desktop Linux operating system. It is built using BlueBuild and shipped as a set of OCI bootable containers, using Fedora's atomic images as a starting point.

## Why does this exist?

One can only deal with finding trojans on work computers so many times. I wanted something that was relatively maintenance-free and relatively "grandma-proof" that was still reasonably secure. [Project Bluefin](https://projectbluefin.io) was considered, but ruled out because of their insistence on flatpak browsers, which I consider to be too big a security compromise. [secureblue](https://secureblue.dev) was considered, but usability was an issue. tetrataenite is sort of like a middle ground between the two.

## What's included?

- **bootc** - Safe, atomic, automatic updates
- **brew** - Easily install CLI tools
- **Bazaar** - A fast, beautiful, and modern app store
- **Google Chrome** - Browse safely and securely with custom policies and flags

## Should I use this?

tetrataenite is tailored exactly to my own taste, and was not made with a general audience in mind. That said, if you want reasonable security out-of-the-box and reasonably little bloat, you are more than welcome to use it. Feedback and PRs are always welcome.

## How to install?

The easiest way is to rebase from an existing Fedora Atomic installation. You will have to rebase to an unsigned image first to get the proper signing keys, and then rebase again to the signed image. For example:

```bash
rpm-ostree rebase ostree-unverified-registry:ghcr.io/evelynrp/tetrataenite-gnome
systemctl reboot

rpm-ostree rebase ostree-image-signed:docker://ghcr.io/evelynrp/tetrataenite-gnome
systemctl reboot
```

Replace `tetrataenite-gnome` with your chosen image from this list:
- tetrataenite-gnome
- tetrataenite-gnome-nvidia-open
- tetrataenite-plasma
- tetrataenite-plasma-nvidia-open

## Design philosophy and decisions

A system service handles automatic bootc updates, and Bazaar handles automatic flatpak updates. BlueBuild's brew module handles automatic updates of brew and brew-installed applications. brew-proxy lets brew play nice with multi-user systems.

Firefox was removed completely and replaced with Google Chrome with policies from [RKNF404's Chromium Hardening Guide](https://github.com/RKNF404/chromium-hardening-guide). While I support Mozilla ideologically, there are some concerns about Firefox's security, especially process isolation. Chrome blocks all extensions EXCEPT uBlock Origin Lite, Bitwarden, and KeePassXC-Browser.

Default app stores such as Gnome Software were removed and replaced with the Bazaar flatpak, configured with secureblue's blocklist, which blocks all web browsers due to internal sandboxing issues in flatpak web browsers. Default fedora and flathub remotes are removed and replaced with a per-user flathub remote limited to the verified subset.

Nvidia images use the nvidia-open kernel modules and are intended for use only on Turing cards and later. Nvidia images are based on BlueBuild base images rather than upstream Fedora Atomic images; enroll BlueBuild's MOK for secure boot compatibility.

VS Code and some fonts were previously included, but have been removed from the image to simplify the codebase and reduce dependencies on external repositories. It is now recommended to install these via brew. You may want to tap [uBlue's homebrew tap](https://github.com/ublue-os/homebrew-tap). Justfiles are included to make it easier to install Microsoft fonts and the Universal Blue homebrew tap.

Because this image is intended to be a turnkey solution for nontechnical users, only Gnome and Plasma images are currently available.

### Testing branch promotion

I dogfood the testing branch and try to break things. If nothing breaks, testing is merged into main.

### Trust surface

- Fedora
- Secureblue's package COPR
- Official Google Chrome repo
- extensions.gnome.org
- Flathub
- brew