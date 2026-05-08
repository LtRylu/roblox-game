# roblox-game

Vibecoded Roblox game scaffold. See `CLAUDE.md` for the full toolchain rundown.

## Quick start

```powershell
# 1. Install Roblox Studio (if you haven't already)
# Run ~/Downloads/RobloxStudioInstaller.exe

# 2. Install the MCP Studio plugin (one time, after Studio is installed)
.\tools\install-mcp-plugin.ps1

# 3. Install pinned tools and packages
rokit install
wally install

# 4. Start the Rojo sync server
rojo serve

# 5. In Studio: open the Rojo plugin → Connect (localhost:34872)
```

## Stack
- Rojo · Wally · Rokit · Selene · StyLua · Lune · luau-lsp · darklua
- Roblox Studio MCP server (registered with Claude Code, user scope)
