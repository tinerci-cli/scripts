#!/bin/bash

# Create a temporary file for the screenshot
SCR_IMG=$(mktemp /tmp/ocr_XXXXXX.png)

# Let the user select a region of the screen
maim -s "$SCR_IMG"

# Check if user canceled the selection
if [ $? -ne 0 ]; then
    rm -f "$SCR_IMG"
    exit 1
fi

# Run OCR using Tesseract and output to stdout, then pipe into xclip
tesseract "$SCR_IMG" stdout -l eng 2>/dev/null | xclip -selection clipboard

# Clean up
rm -f "$SCR_IMG"

# Optional: Send a desktop notification
notify-send "OCR Complete" "Text copied to clipboard!"
