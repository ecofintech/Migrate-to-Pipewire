# Migrate-to-Pipewire
A simple Bash script to **migrate from PulseAudio to PipeWire** with full **Bluetooth headset support**, including HFP (Hands-Free Profile) and microphone functionality via **ofono**.


Tested and verified on **Debian 12 (Bookworm)**.

---

## ✅ Features

- Fully replaces PulseAudio with PipeWire
- Enables `pipewire-pulse` for PulseAudio compatibility
- Installs `wireplumber` for session and device management
- Installs `ofono` to support Bluetooth HFP/HSP profiles (bidirectional audio)
- Configures WirePlumber to support mSBC codec and Bluetooth volume control
- Supports audio + microphone over Bluetooth (e.g., Anker Q30, Sony WH series)
- Includes clean restart and backup of old PulseAudio config

---

## 📦 Dependencies

The script will automatically install:

- `pipewire`
- `pipewire-pulse`
- `wireplumber`
- `libspa-0.2-bluetooth`
- `ofono`
- `pavucontrol`
- `bluetooth`, `bluez`

---

## 🚀 Usage

1. Clone this repository or download the script.

2. Make the script executable:

```
   chmod +x migrate-to-pipewire.sh
```

Run the migration:


```
./migrate-to-pipewire.sh
```
Reconnect your Bluetooth headset manually or via bluetoothctl.

🔍 Post-Migration Verification
Confirm that PipeWire is active:

```
pactl info | grep "Server Name"
✅ Expected: PulseAudio (on PipeWire x.x.x)
```

Check Bluetooth profile and codec:

```
pactl list cards | grep -A10 bluez_card
```
Test your microphone input:

```
pactl list sources short
parecord --device=<device_name> test.wav
paplay test.wav
```

🔁 Optional Rollback
You can revert to PulseAudio by:

Unmasking PulseAudio:

```
systemctl --user unmask pulseaudio.service pulseaudio.socket
```
Disabling PipeWire PulseAudio shim:

```
systemctl --user disable --now pipewire-pulse.service
Restarting your session.
```

📎 License
MIT License — free to use, modify and distribute.

💬 Feedback & Contributions
This script was created and tested on Debian 12 for reliable Bluetooth audio with microphone support.
Feel free to open an issue or pull request to contribute!
