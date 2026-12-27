#!/system/bin/sh

# Paths
DEST_DIR="/data/media/0/Download/Kiwix"
LEGACY_DIR="/data/media/0/Android/media/org.kiwix.kiwixmobile.standalone"
ZIM_FILE="anonymousplanet.org_en_all_2026-05.zim"
SRC_ZIM="/product/media/kiwix/$ZIM_FILE"

# Wait until internal storage (/data/media/0) is decrypted and mounted
retries=0
while [ ! -d "/data/media/0" ] && [ "$retries" -lt 150 ]; do
    sleep 2
    retries=$((retries + 1))
done

if [ ! -d "/data/media/0" ]; then
    exit 0
fi

# Primary destination: /sdcard/Download/Kiwix/ (discovered directly by Kiwix v3.14.1's
# filesystem walker & MediaStore.Files without Android 11+ /Android/media/ restrictions).
if [ ! -f "$DEST_DIR/$ZIM_FILE" ]; then
    mkdir -p "$DEST_DIR"
    chmod 0771 "/data/media/0/Download" 2>/dev/null || true
    chmod 0771 "$DEST_DIR" 2>/dev/null || true

    # If upgrading from v3.1.0, migrate atomically from legacy Android/media path to save space
    if [ -f "$LEGACY_DIR/$ZIM_FILE" ]; then
        if ionice -c 3 cp "$LEGACY_DIR/$ZIM_FILE" "$DEST_DIR/.$ZIM_FILE.tmp"; then
            chmod 0664 "$DEST_DIR/.$ZIM_FILE.tmp"
            mv "$DEST_DIR/.$ZIM_FILE.tmp" "$DEST_DIR/$ZIM_FILE"
            rm -f "$LEGACY_DIR/$ZIM_FILE" 2>/dev/null || true
        else
            rm -f "$DEST_DIR/.$ZIM_FILE.tmp"
        fi
    elif [ -f "$SRC_ZIM" ]; then
        if ionice -c 3 cp "$SRC_ZIM" "$DEST_DIR/.$ZIM_FILE.tmp"; then
            chmod 0664 "$DEST_DIR/.$ZIM_FILE.tmp"
            mv "$DEST_DIR/.$ZIM_FILE.tmp" "$DEST_DIR/$ZIM_FILE"
        else
            rm -f "$DEST_DIR/.$ZIM_FILE.tmp"
        fi
    fi
elif [ -f "$LEGACY_DIR/$ZIM_FILE" ]; then
    # Remove duplicate legacy copy if Download/Kiwix already holds the archive
    rm -f "$LEGACY_DIR/$ZIM_FILE" 2>/dev/null || true
fi

# Create standard Neo Backup, offline OTA & SD/Internal VAU7OS bundle directories
for VAULT_DIR in "/data/media/0/VAU7OS/Backups" "/data/media/0/VAU7OS/ota" "/data/media/0/vau7os"; do
    if [ ! -d "$VAULT_DIR" ]; then
        mkdir -p "$VAULT_DIR"
        chmod 0771 "/data/media/0/VAU7OS" 2>/dev/null || true
        chmod 0771 "$VAULT_DIR" 2>/dev/null || true
    fi
done
