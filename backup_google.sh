#!/bin/bash

# ===============================
# Konfiguracja
# ===============================
KATALOG_DO_BACKUPU="$HOME/Notatki"
NAZWA_BACKUPU="Notatki_$(date +%Y-%m-%d_%H-%M-%S).tar.xz"
REMOTE="gdrive:Backup"  # katalog na Google Drive
TEMP="/tmp/$NAZWA_BACKUPU"

# ===============================
# Tworzenie archiwum
# ===============================
echo "Tworzenie archiwum $NAZWA_BACKUPU ..."
tar -cJf "$TEMP" "$KATALOG_DO_BACKUPU"

# ===============================
# Wysyłka na Google Drive
# ===============================
echo "Wysyłanie na Google Drive do $REMOTE ..."
rclone copy "$TEMP" "$REMOTE" --progress

# ===============================
# Czyszczenie lokalnego pliku tymczasowego
# ===============================
rm "$TEMP"

echo "Backup zakończony!"
