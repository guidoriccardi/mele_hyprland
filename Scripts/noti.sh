#!/bin/sh
# Info sul sistema in stile notifica (versione notify-send)
# Batteria: ${BAT}%
# Schermo: ${BRIGHT}%"


case "$1" in

  -a)
    TIME="$(date +'%I:%M %P')"
    DATE="$(date +'%a, %d %b')"
    CPU_TEMP=$(sensors | grep "Package id 0" | awk '{print $4}')
    BAT="$(cat /sys/class/power_supply/BAT0/capacity)"
    BRIGHT="$(light)"
    RAM_USED=$(free -h | awk '/Mem:/ {print $3 "/" $2}')
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4 "%"}')

    notify-send -t 5000 -h string:bgcolor:#484848 -h string:fgcolor:#ffffff "System Info" \
"TIME: $TIME
DATE: $DATE
CPU: $CPU_TEMP $CPU_USAGE
RAM $RAM_USED"
  ;;

  -b)
    BAT="$(cat /sys/class/power_supply/BAT0/capacity)"
    notify-send "Batteria" "Batteria al ${BAT}%!"
  ;;

  -c)
    BAT="$(cat /sys/class/power_supply/BAT0/capacity)"
    notify-send "Attenzione" \
"Resta il ${BAT}%.
Chiudo picom!
Abbasso tutto!"
  ;;

esac
