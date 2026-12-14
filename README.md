# Editor OS Studio (Client Plugin)

Antigravity plugin and compiled local media runner for **Editor OS Studio**.

## macOS Install (Apple Silicon & Intel)
1. Install FFmpeg if needed: `brew install ffmpeg`
2. Clone and run:
```bash
git clone https://github.com/mohamed-ali-amaira/editor-os-client.git
cd editor-os-client
bash scripts/install-macos.sh
```
Enter your studio server URL and the invite access key (`eos_...`) issued by your admin.

## Windows Install (PowerShell)
1. Install FFmpeg if needed: `winget install Gyan.FFmpeg`
2. Clone and run:
```powershell
git clone https://github.com/mohamed-ali-amaira/editor-os-client.git
cd editor-os-client
powershell -ExecutionPolicy Bypass -File scripts/install-windows.ps1
```
