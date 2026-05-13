# Installs the MCP Studio plugin into Roblox Studio's Plugins folder.
# Run this AFTER Roblox Studio is installed.
# The rbx-studio-mcp.exe installer also writes the plugin, but it requires
# the standard (non-UWP) Studio install. This script wraps it and handles the
# auto-pause at the end.

$exe = Join-Path $env:LOCALAPPDATA 'RobloxMCP\rbx-studio-mcp.exe'
if (-not (Test-Path $exe)) {
    Write-Error "Missing $exe. Download v0.2.365 from https://github.com/Roblox/studio-rust-mcp-server/releases"
    exit 1
}

$pluginsDir = Join-Path $env:LOCALAPPDATA 'Roblox\Plugins'
if (-not (Test-Path $pluginsDir)) {
    Write-Host "Roblox plugins folder not found ($pluginsDir)."
    Write-Host "Open Roblox Studio at least once first, then re-run this script."
    exit 1
}

$stdinFile = Join-Path $env:TEMP 'rbxmcp-stdin.txt'
"`r`n" | Out-File -FilePath $stdinFile -Encoding ascii
$outFile = Join-Path $env:TEMP 'rbxmcp-install.out'
$errFile = Join-Path $env:TEMP 'rbxmcp-install.err'

$proc = Start-Process -FilePath $exe `
    -RedirectStandardInput $stdinFile `
    -RedirectStandardOutput $outFile `
    -RedirectStandardError $errFile `
    -PassThru -WindowStyle Hidden

$proc.WaitForExit(20000) | Out-Null
if (-not $proc.HasExited) { Stop-Process -Id $proc.Id -Force }

Write-Host "--- installer stdout ---"
Get-Content $outFile -ErrorAction SilentlyContinue
Write-Host "--- installer stderr ---"
Get-Content $errFile -ErrorAction SilentlyContinue

$plugin = Join-Path $pluginsDir 'MCPStudioPlugin.rbxm'
if (Test-Path $plugin) {
    Write-Host ""
    Write-Host "OK — plugin installed at $plugin"
    Write-Host "Open Roblox Studio. The plugin should appear in the Plugins tab."
} else {
    Write-Warning "Plugin not found after install. Check stderr above."
}
