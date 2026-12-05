# Tools

Run these commands from the repository root.

## Offline Delta demos

```sh
bash tools/bundle-delta.sh "/sdcard/delta/Scripts/Meion Playground.luau"
MEION_DEMO="$PWD/demo/key-system.luau" bash tools/bundle-delta.sh "/sdcard/delta/Scripts/Meion Key Gate.luau"
```

The bundler inlines `src/Meion.luau` and copies `assets/` into the executor workspace. The default output is `/sdcard/delta/Scripts/Meion Demo.luau`. Set `DELTA_ASSETS` to change the asset destination; set `MEION_DEMO` to select another demo file.

## Icons

```sh
python3 tools/make_icons.py assets/icons 48
python3 tools/fetch-icon-packs.py lucide:search solar:settings-linear
```

`make_icons.py` draws the original demo icons from a 24-unit grid. Output is white on transparent so Roblox can tint it. Arc angles increase in screen coordinates, with Y pointing down.

`fetch-icon-packs.py` downloads 64px Lucide/Solar PNGs for offline use. With no names it refreshes the six gallery icons. `--output` selects another destination. Preserve the [pack license notices](../assets/icons/NOTICE.md).

`png.py` reads and writes non-interlaced, 8-bit RGB/RGBA PNGs without external dependencies. `read(path)` returns `(width, height, channels, pixels)`; pixels are a flat bytearray. `write_rgba(path, width, height, pixels)` writes RGBA data.

## Checks

The Node checks use the optional `luau-web` package. Install it outside the repository if preferred, then point `LUAU_WEB_MODULE` at its entry file:

```sh
LUAU_WEB_MODULE=/path/to/luau-web/src/index.js node tools/test-key-system.mjs
LUAU_WEB_MODULE=/path/to/luau-web/src/index.js node tools/test-icons.mjs
```

These checks compile the Luau source and exercise mocked validation, drag geometry, icon loading and cleanup. They do not render Roblox UI; run the demos in an executor for visual and frame-time testing.
