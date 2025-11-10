
#!/bin/sh
PATCH_DIR="../patches"
if [ -z "$1" ]; then
    echo "Usage: $0 <patch-filename>"
    echo "Example: $0 dwm-alpha-6.4.diff"
    exit 1
fi

PATCH_FILE="$PATCH_DIR/$1"

if [ ! -f "$PATCH_FILE" ]; then
    echo "Patch not found: $PATCH_FILE"
    exit 1
fi

echo "Applying patch: $PATCH_FILE"
patch -p1 < "$PATCH_FILE"

if [ $? -eq 0 ]; then
    echo "✅ Patch applied successfully."
else
    echo "❌ Patch failed! Fix conflicts manually."
fi
