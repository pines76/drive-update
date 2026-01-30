#!/bin/bash

###############################################################################
# Mirror /media/k/500gbinternal/ → /media/k/500gb/
# Deletes files on TARGET that were deleted on SOURCE.
###############################################################################

SOURCE="/media/k/500gbinternal/"
TARGET="/media/k/500gb/"

echo "-----------------------------------------------"
echo "     MIRRORING 500GB DRIVES"
echo "-----------------------------------------------"
echo "Source: $SOURCE"
echo "Target: $TARGET"
echo ""
echo "This will make the target drive EXACTLY match the source."
echo "Files deleted on the source will be deleted on the target!"
echo ""

read -p "Continue? (yes/no): " CONFIRM

if [[ "$CONFIRM" != "yes" ]]; then
    echo "Aborted."
    exit 0
fi

echo ""
echo "Starting mirroring..."
echo ""

rsync -avh --delete --progress "$SOURCE" "$TARGET"

echo ""
echo "Mirroring complete!"
echo "-----------------------------------------------"
