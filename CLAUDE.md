# roblox-game — Claude workspace notes

## Stack
- **Rojo 7** syncs `src/` ↔ Roblox Studio. Project file: `default.project.json`.
- **Wally** for Lua packages (`wally.toml`). Install with `wally install` → drops into `Packages/`.
- **Rokit** pins all CLI tool versions (`rokit.toml`). Run `rokit install` after cloning.
- **Selene** for linting (`selene.toml`), **StyLua** for formatting (`stylua.toml`).
- **Lune** for headless Luau scripts (build pipelines, tests outside Studio).
- **run-in-roblox** for running Lua *inside* a Studio instance from the CLI.
- **luau-lsp** for in-editor type checking. `.vscode/settings.json` is preconfigured.

## Roblox Studio MCP server
Already registered with Claude Code (user scope). Confirm with `claude mcp list` →
`Roblox_Studio: ...rbx-studio-mcp.exe --stdio - ✓ Connected`.

The MCP server proxies tools through a small Studio plugin (`MCPStudioPlugin.rbxm`).
The plugin is installed by running `%LOCALAPPDATA%\RobloxMCP\rbx-studio-mcp.exe`
once (no flags). **This requires Roblox Studio to be installed first.**

## First-run workflow
1. Install Roblox Studio: `~/Downloads/RobloxStudioInstaller.exe`.
2. After Studio is installed, run `tools/install-mcp-plugin.ps1` to drop the plugin
   into the Studio plugins folder.
3. Open Studio, open the plugin from the Plugins tab. Console should say
   "The MCP Studio plugin is ready for prompts".
4. Sync this project into Studio: `rojo serve` here, then in Studio open the Rojo
   plugin and connect (default port 34872).

## Code layout
| Path                    | Mounts to                                |
| ----------------------- | ---------------------------------------- |
| `src/server/`           | `ServerScriptService.Server`             |
| `src/client/`           | `StarterPlayer.StarterPlayerScripts.Client` |
| `src/shared/`           | `ReplicatedStorage.Shared`               |
| `Packages/`             | `ReplicatedStorage.Packages` (from Wally) |

## Common commands
```powershell
rokit install              # install pinned tools listed in rokit.toml
wally install              # fetch packages declared in wally.toml
rojo serve                 # start sync server on :34872
rojo build -o build.rbxl   # build a local place file
selene src/                # lint
stylua src/                # format
lune run tools/<script>    # run a Luau script headless
```

## Style
- Strict mode (`--!strict`) at the top of every Luau file.
- File extension is `.luau` (not `.lua`).
- `init.server.luau` / `init.client.luau` / `init.luau` get folded into the parent folder by Rojo.
- Tabs for indent (StyLua config).
- Avoid `wait()` (deprecated); use `task.wait()`.

## Memory
User context: building a Roblox game from scratch via vibecoding. Treat suggestions as
draft-first — the user prefers to iterate quickly in Studio rather than over-architect.
