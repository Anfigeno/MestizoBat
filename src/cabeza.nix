let
  mestizo = import ../lib/mestizo.nix;
  # xml
in ''
  <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
    <plist version="1.0">
    <dict>
    	<key>author</key>
    	<string>Anfígeno (dolorcriticodevastador@proton.me)</string>
    	<key>name</key>
    	<string>Mestizo</string>
    	<key>semanticClass</key>
    	<string>theme.dark.mestizo</string>
    	<key>colorSpaceName</key>
    	<string>sRGB</string>
    	<key>gutterSettings</key>
    	<dict>
    		<key>background</key>
    		<string>${mestizo.base}</string>
    		<key>divider</key>
    		<string>${mestizo.base}</string>
    		<key>foreground</key>
    		<string>${mestizo.tope_3}</string>
    		<key>selectionBackground</key>
    		<string>${mestizo.tope_2}</string>
    		<key>selectionForeground</key>
    		<string>${mestizo.tope1}</string>
    	</dict>
    	<key>settings</key>
''
