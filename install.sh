#!/usr/bin/env bash
set -e

APP_DIR="$(cd "$(dirname "${BASH_SOURCE}")" && pwd)"
REAL_USER="${SUDO_USER:-$USER}"
REAL_HOME=$(getent passwd "$REAL_USER" | cut -d: -f6)

BIN_DIR="/usr/local/bin"
ICON_DIR="$REAL_HOME/.local/share/icons"
APPS_DIR="$REAL_HOME/.local/share/applications"
DESKTOP_DIR="$REAL_HOME/Desktop"

if [ ! -f "$APP_DIR/Simbox" ]; then
  echo "Simbox binary not found. Run 'qmake && make' first."
  exit 1
fi

# 1. Install binary to /usr/local/bin (uses sudo only if not already root)
if [ "$(id -u)" -eq 0 ]; then
  install -m 755 "$APP_DIR/Simbox" "$BIN_DIR/Simbox"
else
  sudo install -m 755 "$APP_DIR/Simbox" "$BIN_DIR/Simbox"
fi

# 2. Copy the jukebox icon
mkdir -p "$ICON_DIR" "$APPS_DIR"
cp "$APP_DIR/src/images/jukebox.png" "$ICON_DIR/jukebox.png"

# 3. Create the desktop launcher & .m3u file association
cat << EOF > "$APPS_DIR/simbox.desktop"
[Desktop Entry]
Type=Application
Name=SimBox
Comment=Jukebox Playlist Player
Exec=$BIN_DIR/Simbox %f
Icon=$ICON_DIR/jukebox.png
StartupWMClass=Simbox
Terminal=false
Categories=AudioVideo;Audio;Player;
MimeType=audio/x-mpegurl;application/vnd.apple.mpegurl;
EOF

chmod +x "$APPS_DIR/simbox.desktop"

# 4. Copy shortcut to Desktop if present and mark it trusted for GNOME
if [ -d "$DESKTOP_DIR" ]; then
  cp "$APPS_DIR/simbox.desktop" "$DESKTOP_DIR/SimBox.desktop"
  chmod +x "$DESKTOP_DIR/SimBox.desktop"
  chown "$REAL_USER:$REAL_USER" "$DESKTOP_DIR/SimBox.desktop"

  REAL_UID=$(id -u "$REAL_USER")
  if [ "$(id -u)" -eq 0 ]; then
    sudo -u "$REAL_USER" DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$REAL_UID/bus" \
      gio set "$DESKTOP_DIR/SimBox.desktop" metadata::trusted true 2>/dev/null || true
  else
    DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$REAL_UID/bus" \
      gio set "$DESKTOP_DIR/SimBox.desktop" metadata::trusted true 2>/dev/null || true
  fi
fi

# 5. Ensure user owns their .local files even if run with 'sudo make install'
chown -R "$REAL_USER:$REAL_USER" "$ICON_DIR/jukebox.png" "$APPS_DIR/simbox.desktop"

# 6. Refresh menu cache and register .m3u file association
sudo -u "$REAL_USER" update-desktop-database "$APPS_DIR" 2>/dev/null || true
sudo -u "$REAL_USER" xdg-mime default simbox.desktop audio/x-mpegurl 2>/dev/null || true

echo "Installed Simbox to $BIN_DIR/Simbox for user $REAL_USER!"
