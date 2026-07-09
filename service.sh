#!/system/bin/sh

MODDIR="${0%/*}"
LOG="$MODDIR/service.log"

log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') $*" >> "$LOG"
}

apply_setting() {
  /system/bin/settings put global force_fsg_nav_bar 1
  CURRENT="$(/system/bin/settings get global force_fsg_nav_bar 2>/dev/null)"
  log "force_fsg_nav_bar=$CURRENT"
}

(
  : > "$LOG"
  log "waiting for boot_completed"

  until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 2
  done

  log "boot_completed detected"
  sleep 10

  # HyperOS/MIUI may rewrite this setting during startup, so keep asserting it
  # for the early boot window without killing SystemUI or the launcher.
  i=0
  while [ "$i" -lt 18 ]; do
    apply_setting
    sleep 10
    i=$((i + 1))
  done

  log "finished"
) >/dev/null 2>&1 &
