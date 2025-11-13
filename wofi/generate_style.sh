#!/bin/bash
# Generates style.css for Wofi with pywal colors + transparency

# Path to pywal colors
WAL_COLORS="$HOME/.cache/wal/colors.json"

# Convert hex to rgb
hex_to_rgb() {
    local hex=$1
    hex=${hex#"#"}
    printf "%d,%d,%d\n" 0x${hex:0:2} 0x${hex:2:2} 0x${hex:4:2}
}

# Extract pywal colors
BG_HEX=$(jq -r '.colors.background' "$WAL_COLORS")
COLOR7_HEX=$(jq -r '.colors.color7' "$WAL_COLORS")
COLOR4_HEX=$(jq -r '.colors.color4' "$WAL_COLORS")
COLOR0_HEX=$(jq -r '.colors.color0' "$WAL_COLORS")

BG_RGB=$(hex_to_rgb $BG_HEX)
COLOR7_RGB=$(hex_to_rgb $COLOR7_HEX)
COLOR4_RGB=$(hex_to_rgb $COLOR4_HEX)
COLOR0_RGB=$(hex_to_rgb $COLOR0_HEX)

# Generate style.css
cat > "$HOME/.config/wofi/style.css" <<STYLE
/* Auto-generated Wofi style with pywal + transparency */
* { border: none; box-shadow: none; outline: none; }

window {
    font-size: 14px;
    font-family: "JetBrains Mono";
    background-color: rgba($BG_RGB,0.85);
    border-radius: 8px;
}

#outer-box, #inner-box {
    background-color: rgba($BG_RGB,0.85);
}

#entry {
    padding: 5px 10px;
    border-radius: 20px;
}

#entry #text { padding-left: 10px; color: rgba($COLOR7_RGB,1); }

#entry:selected { background-color: rgba($COLOR4_RGB,0.6); }
#entry:selected #text { color: rgba($COLOR0_RGB,1); }

#input { background: transparent; margin: 0px 5px 0px 20px; color: rgba($COLOR7_RGB,1); padding: 5px; }

#image { margin-left: 20px; margin-right: 20px; }
#scroll { margin: 0px; }
STYLE

echo "Wofi style.css generated with pywal colors."
