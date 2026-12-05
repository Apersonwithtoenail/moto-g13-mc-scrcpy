# Moto G13 Minecraft scrcpy Game Mode

Low-latency UHID keyboard/mouse + raw USB audio launcher for playing Minecraft (MojoLauncher/PojavLauncher) on a rooted Moto G13 (Android 14) from Linux.

## What It Does
- **On launch:** Runs `am kill-all`, freezes background RAM/CPU hogs (`googlequicksearchbox`, `messaging`, `com.google.android.as`), force-stops `com.motorola.ccc.ota`, drops page caches, and lowers `vm.swappiness` to `20` via Magisk root to prevent `kswapd0` thrashing.
- **On `Ctrl+C` / exit:** Automatically re-enables frozen packages and restores `vm.swappiness=100`.

## Modes
- `mc-hq` — Native `1600x720` @ 60 FPS fullscreen (`20 Mbps`), raw audio (`40ms` buffer), UHID input, phone display off.
- `mc-fast` — Scaled `960x432` @ 45 FPS windowed (`6 Mbps`), raw audio (`40ms` buffer), UHID input, phone display off.
- `mc-pad` — Zero-video UHID keyboard/mouse + raw audio (`40ms` buffer) while playing on the phone's screen.

## Install

    echo 'source ~/StudioProjects/moto-g13-mc-scrcpy/mc-mode.sh' >> ~/.bashrc
    source ~/.bashrc
