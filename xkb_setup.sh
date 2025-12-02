#!/bin/bash

# Setup script for custom XKB keyboard layout
# Based on official documentation: https://xkbcommon.org/doc/current/user-configuration.html

echo "Creating custom XKB keyboard layout configuration..."
echo ""

# Create the XKB configuration directories
mkdir -p ~/.config/xkb/symbols
mkdir -p ~/.config/xkb/rules

echo "✓ Created directories:"
echo "  ~/.config/xkb/symbols"
echo "  ~/.config/xkb/rules"
echo ""

# Create the symbols file for the custom layout
cat > ~/.config/xkb/symbols/felix << 'EOF'
// Explicit default section required for libxkbcommon < 1.9
// This ensures the system "felix" file is used if it exists
default partial alphanumeric_keys
xkb_symbols {
    include "de(basic)"
};

// Custom layout with umlauts mapped to brackets
partial alphanumeric_keys
xkb_symbols "umlaut_brackets" {
    include "de(basic)"
    name[Group1] = "German Umlaut Brackets";

    //map ö -> ( )
    key <AC10> { [ parenleft, parenright ] };
    
    //map ä -> { }
    key <AC11> { [ braceleft, braceright ] };

    //map ü -> [ ]
    key <AD11> { [ bracketleft, bracketright ] };
};
EOF

echo "✓ Created symbols file: ~/.config/xkb/symbols/custom"
echo ""

# Create the rules file
# The include statement loads the system evdev rules first
cat > ~/.config/xkb/rules/evdev << 'EOF'
// Include the system evdev rules
! include %S/evdev

EOF

echo "✓ Created rules file: ~/.config/xkb/rules/evdev"
echo ""

# Create the XML file for discoverability in KDE and other desktop environments
# This makes the layout appear in the keyboard settings GUI
cat > ~/.config/xkb/rules/evdev.xml << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE xkbConfigRegistry SYSTEM "xkb.dtd">
<xkbConfigRegistry version="1.1">
  <modelList/>
  <layoutList>
    <layout>
      <configItem>
        <name>felix</name>
        <shortDescription>custom</shortDescription>
        <description>Custom Layouts</description>
        <languageList>
          <iso639Id>ger</iso639Id>
        </languageList>
      </configItem>
      <variantList>
        <variant>
          <configItem>
            <name>umlaut_brackets</name>
            <shortDescription>de</shortDescription>
            <description>German Umlaut Brackets</description>
          </configItem>
        </variant>
      </variantList>
    </layout>
  </layoutList>
  <optionList/>
</xkbConfigRegistry>
EOF

echo "✓ Created XML file: ~/.config/xkb/rules/evdev.xml"
echo ""
echo "=========================================="
echo "Configuration complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Log out and log back in (full logout required, not just restart)"
echo "2. Open System Settings → Input Devices → Keyboard → Layouts"
echo "3. Click 'Add Layout'"
echo "4. Look for 'Custom Layouts' in the list"
echo "5. Select 'German Umlaut Brackets' variant"
echo ""
echo "You can then switch between your regular German layout and"
echo "the custom bracket layout using the keyboard indicator."
echo ""
echo "Note: If the layout doesn't appear, check for syntax errors by running:"
echo "  xkbcli compile-keymap --layout custom --variant umlaut_brackets"
echo ""
