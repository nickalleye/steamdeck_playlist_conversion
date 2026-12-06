#!/bin/bash
#
# make_sd_playlists.sh
# Creates Steam Deck-compatible copies of XSPF playlists with adjusted paths.
#
# ============================================================
# VERSION: 1.0.0
# ============================================================
#
# CHANGELOG
# ---------
# 1.0.0 - Initial version
#
# ============================================================

SCRIPT_VERSION="1.0.0"

# ---------- Argument handling ----------
case "$1" in
    --version|-v)
        echo "sdplaylistconvert.sh version $SCRIPT_VERSION"
        exit 0
        ;;
    --help|-h)
        echo "Usage: $0 [--version] [--help]"
        echo
        echo "Creates 'sd_'-prefixed copies of all .xspf files in the current"
        echo "directory, replacing your local music path with the steam deck one."
        echo
        echo "Existing sd_ files are overwritten."
        echo "Original (non-sd_) files are never modified."
        exit 0
        ;;
esac

# ---------- Setup ----------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR" || { echo "ERROR: Cannot enter script directory."; exit 1; }

OLD_PATH="/home/user/music/" #your linux music folder path
NEW_PATH="/run/media/SDcard/music/" #your steam deck music folder path

# ---------- Counters ----------
total_files=0
processed_files=0
overwritten_files=0
cleaned_files=0
total_replacements=0

# ---------- Header ----------
echo "============================================================"
echo " sdplaylistconvert.sh  v$SCRIPT_VERSION"
echo "============================================================"
echo " Working directory : $SCRIPT_DIR"
echo " Replace           : '$OLD_PATH'  ->  '$NEW_PATH'"
echo "============================================================"
echo

# ---------- Cleanup accidental sd_sd_ files ----------
for bad in sd_sd_*.xspf; do
    [ -e "$bad" ] || continue
    rm -f "$bad"
    echo "[CLEAN] Removed accidental file: $bad"
    cleaned_files=$((cleaned_files + 1))
done
[ $cleaned_files -gt 0 ] && echo

# ---------- Build source list: originals only ----------
# Explicitly match *.xspf but NOT sd_*.xspf
files=()
while IFS= read -r -d '' f; do
    base=$(basename "$f")
    [[ "$base" == sd_* ]] && continue
    files+=( "$base" )
done < <(find . -maxdepth 1 -name '*.xspf' -print0 | sort -z)

if [ ${#files[@]} -eq 0 ]; then
    echo "No original .xspf files found."
    exit 1
fi

echo "Found ${#files[@]} original playlist(s) to process."
echo

# ---------- Main loop ----------
for file in "${files[@]}"; do
    total_files=$((total_files + 1))

    newname="sd_${file}"

    # Count occurrences BEFORE replacement
    occurrences=$(grep -o "$OLD_PATH" "$file" 2>/dev/null | wc -l)

    # Copy (overwrite if exists)
    if [ -e "$newname" ]; then
        cp -f "$file" "$newname"
        overwrite_note=" (overwrote existing)"
        overwritten_files=$((overwritten_files + 1))
    else
        cp "$file" "$newname"
        overwrite_note=""
    fi

    # Replace paths in the copy
    sed -i "s|${OLD_PATH}|${NEW_PATH}|g" "$newname"

    echo "[OK]    $file  ->  $newname$overwrite_note"
    echo "        replacements: $occurrences"

    processed_files=$((processed_files + 1))
    total_replacements=$((total_replacements + occurrences))
done

# ---------- Summary ----------
echo
echo "============================================================"
echo " SUMMARY"
echo "============================================================"
printf " Original .xspf files    : %d\n" "$total_files"
printf " Processed (new copies)  : %d\n" "$processed_files"
printf " Overwritten existing    : %d\n" "$overwritten_files"
printf " Accidental files cleaned: %d\n" "$cleaned_files"
printf " Path entries replaced   : %d\n" "$total_replacements"
echo "============================================================"
echo " Done."
