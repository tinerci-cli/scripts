#!/bin/bash

# Pfad definieren
SCHEMA="org.cinnamon.desktop.notifications"
KEY="display-notifications"

# 1. Aktuellen Wert auslesen
CURRENT_VALUE=$(gsettings get $SCHEMA $KEY)
echo "Aktueller Status von $KEY: $CURRENT_VALUE"

# 2. Wert umkehren und neu setzen
if [ "$CURRENT_VALUE" = "true" ]; then
    notify-send -t 3000 "Benachrichtigunen werden deaktiviert"
    gsettings set $SCHEMA $KEY false
    echo "Neuer Status: false (Benachrichtigungs-Popups deaktiviert)"
else
    gsettings set $SCHEMA $KEY true
    echo "Neuer Status: true (Benachrichtigungs-Popups aktiviert)"
    notify-send -t 3000 "Benachrichtigunen wurden aktiviert"
fi
