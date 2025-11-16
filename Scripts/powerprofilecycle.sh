#!/bin/sh

# Comandi per ottenere e impostare il profilo
PGET="powerprofilesctl get"
PSET="powerprofilesctl set"

# Mostra il menu con wofi (usa linee separate)
CHOICE=$(printf "performance\nbalanced\npower-saver" | wofi --dmenu --prompt "Power Profile")

# Se esci senza scegliere nulla
[ -z "$CHOICE" ] && exit 0

case "$CHOICE" in
  performance)
    $PSET performance
    notify-send -t 1000 -h string:bgcolor:#484848 -h string:fgcolor:#ffffff "Performance"
    ;;
  balanced)
    $PSET balanced
    notify-send -t 1000 -h string:bgcolor:#484848 -h string:fgcolor:#ffffff "Balanced"
    ;;
  power-saver)
    $PSET power-saver
    notify-send -t 1000 -h string:bgcolor:#484848 -h string:fgcolor:#ffffff "Power Saver"
    ;;
  *)
    notify-send "Power profile non valido"
    exit 1
    ;;
esac

exit 0
