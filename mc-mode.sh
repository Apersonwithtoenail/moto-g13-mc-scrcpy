#!/usr/bin/env bash
# Moto G13 (Android 14, Magisk rooted) scrcpy Game Mode launcher with auto-cleanup

_mc_run() {
  local cleanup_done=0
  _mc_restore() {
    [ "$cleanup_done" -eq 1 ] && return
    cleanup_done=1
    echo -e "\n[MC-Mode] Restoring Moto G13 apps and default swappiness..."
    adb shell "pm enable com.google.android.googlequicksearchbox; pm enable com.google.android.apps.messaging; pm enable com.google.android.as; su -c 'sysctl -w vm.swappiness=100'" >/dev/null 2>&1
    echo "[MC-Mode] Moto G13 restored."
  }

  trap _mc_restore INT TERM EXIT

  echo "[MC-Mode] Killing background apps, freezing hogs & lowering swappiness..."
  adb shell "am kill-all; pm disable-user --user 0 com.google.android.googlequicksearchbox; pm disable-user --user 0 com.google.android.apps.messaging; pm disable-user --user 0 com.google.android.as; su -c 'sysctl -w vm.swappiness=20; sync; echo 3 > /proc/sys/vm/drop_caches; am force-stop com.motorola.ccc.ota'" >/dev/null 2>&1

  "$@"

  _mc_restore
  trap - INT TERM EXIT
}

mc-hq() {
  _mc_run env SDL_RENDER_VSYNC=0 scrcpy -b 20M --max-fps 60 --audio-codec=raw --audio-buffer=40 --mouse=uhid --keyboard=uhid --turn-screen-off --stay-awake --render-driver=opengl --fullscreen
}

mc-fast() {
  _mc_run env SDL_RENDER_VSYNC=0 scrcpy -m 960 -b 6M --max-fps 45 --audio-codec=raw --audio-buffer=40 --mouse=uhid --keyboard=uhid --turn-screen-off --stay-awake --render-driver=opengl
}

mc-pad() {
  _mc_run scrcpy --no-video --audio-codec=raw --audio-buffer=40 --mouse=uhid --keyboard=uhid --stay-awake
}
