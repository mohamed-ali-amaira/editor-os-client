$ErrorActionPreference = "Stop"

$RootDir = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$PluginDest = Join-Path $env:USERPROFILE ".gemini\config\plugins\editor-os"
$BinDir = Join-Path $PluginDest "bin"
$BinDest = Join-Path $BinDir "editor-os-mcp.exe"
$LocalBin = Join-Path $RootDir "dist\editor-os-mcp-windows-amd64.exe"
$ReleaseUrl = "https://github.com/mohamed-ali-amaira/editor-os-client/releases/download/v0.2.0/editor-os-mcp-windows-amd64.exe"

if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) {
    Write-Error "ffmpeg not found on PATH. Install it first with: winget install Gyan.FFmpeg"
    exit 1
}

New-Item -ItemType Directory -Force -Path $BinDir | Out-Null
Copy-Item -Path (Join-Path $RootDir "plugin\*") -Destination $PluginDest -Recurse -Force

if (Test-Path $LocalBin) {
    Copy-Item -Path $LocalBin -Destination $BinDest -Force
} else {
    Write-Host "Downloading editor-os-mcp-windows-amd64.exe from release v0.2.0..."
    Invoke-WebRequest -Uri $ReleaseUrl -OutFile $BinDest
}

$McpConfig = @{
    mcpServers = @{
        "editor-os" = @{
            command = $BinDest
            args = @()
        }
    }
} | ConvertTo-Json -Depth 4
Set-Content -Path (Join-Path $PluginDest "mcp_config.json") -Value $McpConfig -Encoding UTF8

Write-Host "Installed Editor OS Studio plugin to $PluginDest"
$ServerUrl = Read-Host "Studio server URL (e.g. https://editor-os-api.up.railway.app)"
$AccessKey = Read-Host "Editor invite access key (eos_...)"
if ($ServerUrl -and $AccessKey) {
    & $BinDest login $ServerUrl $AccessKey
} else {
    Write-Host "Skipped login. Run '$BinDest login <SERVER_URL> <ACCESS_KEY>' or use the login tool in Antigravity."
}
