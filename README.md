# Herdr for Linux

Prebuilt [Herdr](https://github.com/herdrdev/herdr-app) desktop app and herdr-core for Linux,
x86_64 and aarch64. Installs from the files in this repo: nothing to build, nothing to download.

## Install

```sh
git clone https://github.com/pj-99/hedr-linux-build.git
cd hedr-linux-build
sh install.sh
```

The app goes to `~/.local/share/herdr-app`, the commands (`herdr-app`, `herdr-core`, `hc`)
to `~/.local/bin`, and Herdr shows up in your app launcher. If
`~/.config/herdr-app/settings.json` doesn't exist yet, it is created with automatic updates
and usage telemetry turned off.

Needs a desktop session, a working Vulkan driver, `libxcb` and `libxkbcommon`.

## Update

```sh
sh fetch.sh
git add -A && git commit -m "Herdr <version>" && git push
```

Then `git pull && sh install.sh` wherever Herdr is installed. Running terminals keep running.

## Source

Unofficial mirror. The files in `releases/` are unchanged from https://releases.herdr.dev,
and `install.sh` checks their sha256. Herdr is Apache-2.0; see `LICENSE` in each tarball.
