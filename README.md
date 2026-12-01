# headed-chrome-cdp-mac

Headed Chrome in a Docker container for Github Actions CI. CDP exposed on port 9222, intended
for running Playwright/CDP tests against a real Chrome instance. The display is provided by
Xvfb inside the container, so the same image runs self-contained on macOS and on Linux CI
runners with no host X server.

## Files

- `Dockerfile` — builds the image
- `start-chrome.sh` — Chrome launch command (runs inside the container under supervisord)
- `supervisord.conf` — runs Xvfb + Chrome + socat (bridges 9222 → 127.0.0.1:9223)
- `local.conf` — fontconfig
- `seccomp/chrome.json` — seccomp profile from jfrazelle/dotfiles with added statx, openat2, clone3, faccessat2 (faccessat2 is required for the container to start under OrbStack)
- `cdprun` — convenience script to launch the container with the right host env

## Prerequisites

- Docker Desktop (macOS) or Docker (Linux / CI)

No host X server is required — Xvfb runs inside the container.

## Build

    docker build -t chrome-cdp-xvfb:local .

## Run

    cp seccomp/chrome.json ~/chrome.json
    mkdir ~/chrome-cdp-profile
    ./cdprun

## Verify

    curl http://127.0.0.1:9222/json/version

## Credits 

[Jess Frazelle](https://github.com/jessfraz) for [jess/chrome](https://github.com/jessfraz/dockerfiles/tree/master/chrome)
