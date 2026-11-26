#!/data/data/com.termux/files/usr/bin/bash

REPO_USER="vickyop725-hue"
REPO_NAME="vtx-pathcer"

echo ""
echo "═══════════════════════════════════════════"
echo "   🔧 VTX PATCHER INSTALLER"
echo "═══════════════════════════════════════════"
echo ""

echo "[*] Updating packages..."
pkg update -y > /dev/null 2>&1

echo "[*] Installing dependencies..."
pkg install -y python openjdk-17 apksigner zipalign openssl-tool curl

echo "[*] Downloading compiled engine..."
BINARY_PATH="/data/data/com.termux/files/home/vtx_binary"
# Yahan 'vtx_binary' ki jagah 'all' kar diya hai
curl -sL "https://raw.githubusercontent.com/$REPO_USER/$REPO_NAME/main/all" -o "$BINARY_PATH"

if [ -f "$BINARY_PATH" ]; then
    chmod +x "$BINARY_PATH"
    echo "[✓] Engine downloaded and ready!"
else
    echo "[!] Download failed. Check GitHub repo."
    exit 1
fi

echo "[*] Creating launcher..."
cat > /data/data/com.termux/files/usr/bin/vtxpatcher << EOF
#!/data/data/com.termux/files/usr/bin/bash
$BINARY_PATH
EOF

# Permissions set karo
chmod +x /data/data/com.termux/files/usr/bin/vtxpatcher

echo ""
echo "═══════════════════════════════════════════"
echo "   ✅ INSTALLED SUCCESSFULLY"
echo "═══════════════════════════════════════════"
echo ""
echo "Ab terminal mein bas ye type karo:"
echo "  vtxpatcher"
echo ""
