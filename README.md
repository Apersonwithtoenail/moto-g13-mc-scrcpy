# Moto G13 Minecraft scrcpy Game Mode

Low-latency UHID keyboard/mouse + raw USB audio launcher for playing Minecraft (MojoLauncher/PojavLauncher) on a rooted Moto G13 (Android 14) from Linux.

## Features
- **Automatic memory & swap tuning:** Runs `am kill-all`, freezes background RAM/CPU hogs (`googlequicksearchbox`, `messaging`, `com.google.android.as`), force-stops `com.motorola.ccc.ota`, drops page caches, and lowers `vm.swappiness` to `20` via Magisk root to stop `kswapd0` thrashing.
- **Auto-restore on exit:** Automatically re-enables frozen packages and restores `vm.swappiness=100` when pressing `Ctrl+C` or closing `scrcpy`.
- **Direct UHID input & raw audio:** Passes hardware-level keyboard/mouse events (`--mouse=uhid --keyboard=uhid`) and uncompressed USB audio (`--audio-codec=raw --audio-buffer=40`).

## Requirements
- Rooted Moto G13 (Android 14, Magisk) with USB debugging enabled
- Linux host with `adb` and `scrcpy` 3.0+ installed

## Install

    git clone https://github.com/Apersonwithtoenail/moto-g13-mc-scrcpy.git
    cd moto-g13-mc-scrcpy
    chmod +x mc-mode.sh
    echo 'source ~/StudioProjects/moto-g13-mc-scrcpy/mc-mode.sh' >> ~/.bashrc
    source ~/.bashrc

## Usage

    mc-hq      # Native 1600x720 @ 60 FPS fullscreen (20 Mbps), raw audio, phone screen off
    mc-fast    # Scaled 960x432 @ 45 FPS windowed (6 Mbps), raw audio, phone screen off
    mc-pad     # Zero-video UHID keyboard/mouse + raw audio while playing on the phone display

## License
MIT
