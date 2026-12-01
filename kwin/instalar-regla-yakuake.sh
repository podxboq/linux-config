#!/bin/sh
# Regla de KWin: yakuake en todas las actividades (Plasma 6.8 lo dejaba ligado
# a la actividad activa al arrancar y cambiaba de actividad al invocarlo).
# Idempotente: se puede ejecutar varias veces.
set -e
C=~/.config/kwinrulesrc
ID=5b1f3c0e-7a0d-4c53-9d1e-0a1b2c3d4e5f
K="kwriteconfig6 --file $C --group $ID"
$K --key Description "yakuake en todas las actividades"
$K --key activity 00000000-0000-0000-0000-000000000000
$K --key activityrule 2
$K --key wmclass "yakuake org.kde.yakuake"
$K --key wmclasscomplete true
$K --key wmclassmatch 1
order=$(kreadconfig6 --file $C --group General --key Order)
case ",$order," in
  *",$ID,"*) ;;
  *) kwriteconfig6 --file $C --group General --key Order "${order:+$order,}$ID"
     kwriteconfig6 --file $C --group General --key count "$(echo "${order:+$order,}$ID" | tr ',' '\n' | wc -l)" ;;
esac
qdbus6 org.kde.KWin /KWin reconfigure
