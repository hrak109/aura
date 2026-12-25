<div align="center">

# Aura

### *Live Home Security Streaming Matrix for Wyze Cameras*

A sleek, glassmorphic, low-latency home security streaming matrix designed for **Wyze cameras** on Windows 11. Aura bridges your Wyze camera network with real-time local **WebRTC** live feeds powered by `go2rtc`—complete with a native Windows control panel and an interactive web dashboard accessible across your home network.

> **Compatibility Note:** Aura uses the Wyze API and currently supports **Wyze cameras and products only**.

[![Platform](https://img.shields.io/badge/Platform-Windows%2011%20(x64)-0078D4?style=for-the-badge&logo=windows11&logoColor=white)](https://github.com/hrak109/aura/releases/latest)
[![Latest Release](https://img.shields.io/github/v/release/hrak109/aura?style=for-the-badge&label=Download&color=c084fc)](https://github.com/hrak109/aura/releases/latest)
[![License](https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge)](LICENSE)
[![Haistellar](https://img.shields.io/badge/By-Haistellar-6366f1?style=for-the-badge)](https://haistellar.com/products/aura)

</div>

---

## 📥 Download & Install (Windows 11)

### Option 1: Windows 11 Installer *(Recommended)*
1. Go to the **[Latest Release](https://github.com/hrak109/aura/releases/latest)**.
2. Download **`Aura-Setup-v1.0.0.exe`**.
3. Double-click the installer and follow the setup wizard:
   - Installs cleanly to `C:\Program Files\Aura`.
   - Creates **Start Menu** and **Desktop** shortcuts (optional).
   - Automatically configures **Windows Defender Firewall** rules for LAN streaming (ports `8000`, `1984`, `8555` TCP/UDP) and removes them cleanly on uninstall.
   - Optional **Launch automatically when Windows starts** checkbox.
   - Stores your configuration (`.env`), `go2rtc.exe`, and logs in **`%APPDATA%\Aura\`** so updates never wipe your setup.
   - Cleanly removable anytime from **Windows Settings → Apps → Installed apps → Aura**.

> **Windows SmartScreen Notice:** Because this free open-source release is not signed with a paid EV code-signing certificate, Windows may show *"Windows protected your PC"*. Click **More info** → **Run anyway** to proceed. You can verify the download hash against `SHA256SUMS.txt` attached to every release.

### Option 2: Portable Executable (`Aura.exe`)
1. Download **`Aura.exe`** from the **[Latest Release](https://github.com/hrak109/aura/releases/latest)**.
2. Place `Aura.exe` inside a dedicated folder (for example, `C:\Aura\`).
3. Double-click `Aura.exe` to start—your `.env`, `go2rtc.exe`, and logs will be created next to it.
   - *Note:* If you want phones or other PCs on your Wi-Fi to view streams in portable mode, allow Windows Firewall access when prompted (or open TCP `8000`, TCP `1984`, and TCP/UDP `8555`).

### Option 3: Run from Python Source
1. Ensure **Python 3.10+** is installed with **Add Python to PATH** enabled.
2. Clone this repository:
   ```powershell
   git clone https://github.com/hrak109/aura.git
   cd aura
   ```
3. Right-click `run_aura.bat` and select **Run as Administrator** (automatically sets up Firewall rules and installs dependencies), **or** run:
   ```powershell
   pip install -r requirements.txt
   python launcher.py
   ```
4. Open **`http://localhost:8000`** in your browser.

---

## 🔑 First-Time Setup Wizard

On first launch, Aura opens the setup wizard at `http://localhost:8000/setup`:

1. **Wyze Account Credentials:** Enter your Wyze account email and password.
2. **Wyze Developer API Keys:** Enter your **Key ID** (`WYZE_CLIENT_ID`) and **Key Secret** (`WYZE_API_KEY`).
   - Generate these for free at the [Wyze Developer Console](https://developer-api-console.wyze.com/).
3. **Aura Local Dashboard Password:** Choose a password to protect your camera grid when accessed from other devices on your local network.
4. Click **Launch Aura!**:
   - Credentials are saved locally to `.env` (`%APPDATA%\Aura\.env` when installed via Setup, or next to `Aura.exe` in portable mode).
   - Aura automatically discovers your Wyze cameras, downloads the `go2rtc` streaming engine if missing, generates `go2rtc.yaml`, and starts live WebRTC streaming.

---

## 📱 Viewing Streams on Phones, Tablets & Other LAN Devices

1. Check the **SERVER URL** displayed in the Aura Control Panel (e.g., `http://192.168.1.42:8000`).
2. Open that address from any phone, tablet, or computer connected to the **same home Wi-Fi / LAN**.
3. Log in with the dashboard password you created during setup.

**Network Ports Used:**
| Port | Protocol | Purpose |
| :--- | :--- | :--- |
| `8000` | TCP | Aura Web Dashboard & Setup Portal |
| `1984` | TCP | `go2rtc` Signaling & Stream API |
| `8555` | TCP / UDP | WebRTC Media Streaming |

---

## ✨ Features

- **Low-Latency WebRTC Streaming:** Powered by `go2rtc` for near-instant live feeds with automatic HD/SD quality switching based on tile size, DTLS fallback, and a stream watchdog with sleep/wake recovery.
- **Native Windows Control Panel:** Dark-themed desktop launcher with live color-coded system logs, configurable auto-restart intervals (`1 Hour` – `3 Days` or `Never`), one-click stream reboot, and clean shutdown.
- **Interactive Matrix Dashboard:** Drag-and-drop camera reordering, corner-drag column span resizing (`1`–`5` columns), aspect modes (*Stretch*, *Crop*, *Fit*), and accent themes (*Emerald*, *Cyan*, *Violet*, *Amber*).
- **Plug-and-Play Setup Wizard:** Guided browser setup with zero manual YAML or `.env` editing.
- **Hardened Local Controls:** Sensitive admin actions (Stream Reboot, Core Server Shutdown) enforce host loopback checks (`127.0.0.1` / `::1`) and session authentication.

---

## ❓ Troubleshooting & FAQ

- **Windows Defender SmartScreen says "Unknown Publisher"**: Click **More info** → **Run anyway**. Check `SHA256SUMS.txt` on the release page with PowerShell: `Get-FileHash .\Aura-Setup-v1.0.0.exe -Algorithm SHA256`.
- **Other devices on Wi-Fi can't connect**: Verify both devices are on the same local network, your Windows network profile is set to **Private** (not Public), and ports `8000`, `1984`, and `8555` are allowed in Windows Defender Firewall.
- **Cameras don't load after password/key change**: Delete `.env` inside `%APPDATA%\Aura\` (or next to your portable `Aura.exe`) and relaunch Aura to rerun the Setup Wizard.
- **Where are my files stored?**
  - **Installer mode:** `%APPDATA%\Aura\` (`.env`, `go2rtc.exe`, `go2rtc.yaml`, `go2rtc.log`)
  - **Portable / Source mode:** Same folder as `Aura.exe` or `main.py`

---

## 🛠️ Building from Source

```powershell
# On Windows 11 with Python 3.10+ (and optional Inno Setup 6)
build_exe_windows.bat
```

- Portable executable output: `dist\Aura.exe`
- Windows 11 Setup installer output (when Inno Setup 6 is installed): `dist-installer\Aura-Setup-v1.0.0.exe`

Official releases are automatically built on `windows-latest` and published via [GitHub Actions](.github/workflows/release.yml) whenever a `v*.*.*` tag is pushed.

---

## 📁 Project Structure

```text
aura/
├── launcher.py                 # Native Windows Tkinter control panel & server manager
├── main.py                     # FastAPI backend, Wyze discovery & go2rtc controller
├── paths.py                    # Portable vs installed (%APPDATA%\Aura) path resolver
├── templates/
│   ├── dashboard.html          # Live WebRTC camera grid dashboard
│   ├── login.html              # Session authentication gateway
│   └── setup.html              # First-run credential setup wizard
├── installer/
│   ├── aura_setup.iss          # Inno Setup Windows 11 installer script
│   └── .installed              # Marker file enabling %APPDATA%\Aura mode
├── .github/workflows/
│   └── release.yml             # Automated Windows build & GitHub Release workflow
├── aura.spec                   # PyInstaller standalone executable specification
├── aura.ico                    # Application icon
├── build_exe_windows.bat       # Local Windows .exe + installer builder
├── run_aura.bat                # Run from source with firewall setup
├── requirements.txt            # Python dependencies
└── LICENSE                     # MIT License
```

---

## 📄 License

Licensed under the [MIT License](LICENSE) — © 2026 [Haistellar](https://haistellar.com).
