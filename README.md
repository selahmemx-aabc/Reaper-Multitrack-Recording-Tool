# Reaper-Multitrack-Recording-Tool

Lua ReaScript to create **N mono tracks** and **M stereo pairs** with sequential input routing and **Record Arm** enabled.

It creates the mono tracks first (e.g. `Input 1, 2, 3...`), then creates the stereo pair tracks immediately following the last mono input (e.g. `Input 9/10, 11/12...`), names them sequentially (appending `ST` to stereo pairs), and enables Record Arm on all created tracks.

## Requirements
None. Uses only native REAPER ReaScript Lua API functions (no SWS or external extensions needed).

## How to use
1. Go to **Actions > Show action list...** (`?`).
2. Click **New action... > New ReaScript...**, save it as `Multitrack Recording Tool.lua`, and paste the code.
3. Save (`Ctrl+S` / `Cmd+S`) and optionally assign it to a shortcut or toolbar button.
