#!/bin/bash

# Directory containing this script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FONTS_DIR="${SCRIPT_DIR}/fonts"
JS_FILE="${SCRIPT_DIR}/fonts.js"

echo "Generating font configuration..."

# Start the JavaScript file
cat > "$JS_FILE" << 'EOL'
if (window.g_font_infos === undefined) { window.g_font_infos = []; }
window.g_font_infos = window.g_font_infos.concat([
EOL

# Process each font file
first=true
for font in "$FONTS_DIR"/*.{ttf,TTF,otf}; do
    if [ -f "$font" ]; then
        # Get font name using fc-scan
        font_name=$(fc-scan --format "%{family}\n" "$font" | head -n 1)
        
        # Skip if no font name found
        [ -z "$font_name" ] && continue
        
        # Add comma if not first entry
        if [ "$first" = true ]; then
            first=false
        else
            echo "," >> "$JS_FILE"
        fi
        
        # Add font configuration
        cat >> "$JS_FILE" << EOL
  {
    "name": "${font_name}",
    "family": "${font_name}",
    "type": "regular",
    "italic": false,
    "bold": false
  }
EOL
    fi
done

# Close the JavaScript array
cat >> "$JS_FILE" << 'EOL'
]);
EOL

echo "Font configuration generated. Rebuilding container..."

# Rebuild and restart the container
docker compose build onlyoffice
docker compose up -d --force-recreate onlyoffice

echo "Done! Please wait a few moments for OnlyOffice to restart, then refresh your browser."