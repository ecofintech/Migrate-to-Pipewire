#!/bin/bash

set -e

echo "🔧 Migrating from PulseAudio to PipeWire with Bluetooth and ofono support..."

# 1. Install required packages
echo "📦 Installing required packages..."
sudo apt update
sudo apt install -y \
  pipewire \
  pipewire-pulse \
  pipewire-audio-client-libraries \
  wireplumber \
  libspa-0.2-bluetooth \
  ofono \
  pavucontrol \
  pulseaudio-utils \
  bluetooth bluez

# 2. Disable PulseAudio
echo "🛑 Disabling PulseAudio..."
systemctl --user stop pulseaudio.service pulseaudio.socket || true
systemctl --user mask pulseaudio.service pulseaudio.socket || true

# 3. Enable and start PipeWire services
echo "🚀 Enabling PipeWire services..."
systemctl --user enable --now pipewire pipewire-pulse wireplumber

# 4. Optional: Configure WirePlumber for improved Bluetooth audio (mSBC, HFP support)
echo "⚙️ Configuring WirePlumber for enhanced Bluetooth audio (mSBC)..."
mkdir -p ~/.config/wireplumber/bluetooth.lua.d
cat <<EOF > ~/.config/wireplumber/bluetooth.lua.d/custom-config.lua
bluez_monitor.properties = {
  ["bluez5.msbc-support"] = true,
  ["bluez5.enable-msbc"] = true,
  ["bluez5.enable-hw-volume"] = true
}
EOF

# 5. Restart user services to apply changes
echo "🔄 Restarting user services..."
systemctl --user daemon-reexec
systemctl --user restart wireplumber pipewire pipewire-pulse

# 6. Optional: Backup old PulseAudio config
echo "🧹 Backing up old PulseAudio configuration..."
mv ~/.config/pulse ~/.config/pulse.bak 2>/dev/null || true

echo ""
echo "✅ Migration complete!"
echo ""
echo "You can verify the setup with:"
echo "  pactl info | grep 'Server Name'  ➜ Should return: PulseAudio (on PipeWire ...)"
echo ""
echo "Reconnect your Bluetooth headset, then check the active profile and codec with:"
echo "  pactl list cards | grep -A10 bluez_card"
echo ""
echo "To check microphone input:"
echo "  pactl list sources short"
echo "  parecord --device=<device_name> test.wav"
echo ""
echo "💡 Tip: If audio artifacts persist, try logging out and back in."
echo ""
