# Reaper-Multitrack-Recording-Tool

Lua ReaScript to create **N mono tracks** and **M stereo pairs** with sequential input routing and **Record Arm** enabled.

It creates the mono tracks first (e.g. `Input 1, 2, 3...`), then creates the stereo pair tracks immediately following the last mono input (e.g. `Input 9/10, 11/12...`), names them sequentially (appending `ST` to stereo pairs), and enables Record Arm on all created tracks.

## Requirements
None. Uses only native REAPER ReaScript Lua API functions (no SWS or external extensions needed).

## How to use
1. Go to **Actions > Show action list...** (`?`).
2. Click **New action... > New ReaScript...**, save it as `Multitrack Recording Tool.lua`, and paste the code (or download the file and use **Load ReaScript...**).
3. Save (`Ctrl+S` / `Cmd+S`) and optionally assign it to a shortcut or toolbar button.

---

# Reaper-Multitrack-Recording-Tool (Español)

ReaScript en Lua para crear **N pistas mono** y **M pares estéreo** en un solo paso, con ruteo de entrada secuencial y **Record Arm** activado.

Crea primero las pistas mono (ej. `Input 1, 2, 3...`), después los pares estéreo tomando el siguiente canal libre (ej. `Input 9/10, 11/12...`), las nombra de forma secuencial (agregando `ST` a los pares estéreo) y deja todas armadas para grabar.

## Requisitos
Ninguno. Usa únicamente funciones nativas de la API de ReaScript en Lua (no requiere SWS ni extensiones externas).

## Cómo usarlo
1. En REAPER ve a **Actions > Show action list...** (`?`).
2. Haz clic en **New action... > New ReaScript...**, guárdalo como `Multitrack Recording Tool.lua` y pega el código (o descarga el archivo y usa **Load ReaScript...**).
3. Guarda (`Ctrl+S` / `Cmd+S`) y, si quieres, asígnalo a un atajo de teclado o botón de tu barra de herramientas.
