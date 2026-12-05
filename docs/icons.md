# Icons

Tabs and groups accept Roblox image IDs, workspace image paths, and named Lucide or Solar icons:

```lua
local home = window:AddTab({
	Name = "Home",
	Icon = "lucide:house",
})

local settings = home:AddGroup({
	Name = "Settings",
	Icon = "solar:settings-linear",
})
```

Use lowercase `pack:name` syntax. Find names in the [Lucide collection](https://icon-sets.iconify.design/lucide/) or [Solar collection](https://icon-sets.iconify.design/solar/). Solar names include the style suffix, for example `solar:home-2-linear`, `solar:key-bold` or `solar:widget-2-outline`.

The library tints icons with the existing tab/group colors. Named icons do not add decorative icons to window chrome or notifications.

## Loading and caching

Roblox cannot display the packs' SVG files directly. Meion requests a white 64px PNG through **wsrv.nl**, using the **Iconify** SVG service as its source, then registers the PNG with `getcustomasset` or `getsynasset`.

- Downloads run in the background; creating a tab or group does not wait for HTTP.
- Repeated names share a request and a registered asset.
- At most three icon requests run concurrently.
- PNGs are saved at `Meion/icons/<pack>/<name>.png` in the executor workspace and reused on later runs.
- Missing or failed icons warn once per name per library instance, rather than retrying on every UI update. The slot remains blank; other controls keep working. Reload the library to retry, or register a fallback as shown below.
- Closing the window or destroying an individual image prevents late image updates. A shared download may finish to populate the cache.

Uncached names require internet access and executor file/custom-asset APIs. These public services are external dependencies and may be unavailable or rate-limited. Only icon names are sent to the icon services, not submitted keys or validator context. Raw HTTP image URLs passed without a pack prefix retain the existing pass-through behavior; Roblox may not accept arbitrary image hosts.

## Studio, private hosting and offline overrides

Register images **before** using their names to bypass public downloads. Use uploaded Roblox image IDs in Studio, or your own PNG paths/content URLs in an executor:

```lua
Meion:RegisterIcons("lucide", {
	house = 1234567890,
	["settings-2"] = "rbxassetid://2345678901",
})

Meion:RegisterIcons("solar", {
	["home-2-linear"] = "MyProject/icons/home.png",
})
```

The IDs above are placeholders; replace them with your own image assets. Registration overrides the default source for that name and clears its in-memory success/failure cache. Registering a name while it is loading is rejected to avoid replacing an in-flight result. Named icons use these overrides with the same `Icon = "pack:name"` syntax.

Alternatively, keep using `Icon = "rbxassetid://..."`, `Icon = 1234567890`, or `Icon = "MyProject/icons/home.png"` directly.

## Explicit preloading

```lua
local results = Meion:PreloadIcons({
	"lucide:house",
	"solar:home-2-linear",
})
```

Unlike assigning `Icon`, this call **yields** until each requested image has been resolved. It returns a name → content ID table, with `""` for failed resolutions. If your application uses a key gate, call it after the accepted-window guard to keep preload requests behind validation.

## Bundling PNGs

The playground's **Icon packs** tab demonstrates both packs. Its six sample PNGs are included under `assets/icons/lucide` and `assets/icons/solar`, so the offline Delta bundle needs no icon service for those names.

Fetch additional PNGs before building:

```sh
python3 tools/fetch-icon-packs.py lucide:search solar:settings-linear
bash tools/bundle-delta.sh
```

With no icon arguments, the fetch tool refreshes the six gallery PNGs. `--output` changes the destination. The normal bundler copies these directories into the executor workspace.

## Licenses and testing

Lucide is ISC-licensed, with some Feather-derived icons under MIT. Solar is CC BY 4.0 by 480 Design. Preserve the relevant notices and attribution when redistributing icons; see [assets/icons/NOTICE.md](../assets/icons/NOTICE.md). Meion's MIT license does not replace these licenses.

`node tools/test-icons.mjs` runs mocked checks for name parsing, PNG validation, caching, asynchronous assignment, throttling and cleanup. It uses optional `luau-web`, with `LUAU_WEB_MODULE` supported for an external installation. Actual image rendering still needs testing in Roblox.
