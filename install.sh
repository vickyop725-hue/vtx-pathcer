#!/data/data/com.termux/files/usr/bin/bash

REPO_USER="vickyop725-hue"
REPO_NAME="vtx-pathcer"

echo "═══════════════════════════════════════════"
echo "   🔧 VTX PATCHER INSTALLER"
echo "═══════════════════════════════════════════"

echo "[*] Installing dependencies..."
pkg update -y > /dev/null 2>&1
pkg install -y python openjdk-17 apksigner zipalign openssl-tool curl shc

echo "[*] Downloading engine..."
BINARY_PATH="$HOME/all"
curl -sL "https://raw.githubusercontent.com/$REPO_USER/$REPO_NAME/main/all" -o "$BINARY_PATH"

if [ -f "$BINARY_PATH" ]; then
    chmod +x "$BINARY_PATH"
    echo "[✓] Engine ready!"
else
    echo "[!] Download failed."
    exit 1
fi

echo "[*] Creating launcher..."
cat > /data/data/com.termux/files/usr/bin/vtxpatcher << EOF
#!/data/data/com.termux/files/usr/bin/bash
$BINARY_PATH
EOF

chmod +x /data/data/com.termux/files/usr/bin/vtxpatcher

echo "✅ INSTALLED! Run: vtxpatcher"
