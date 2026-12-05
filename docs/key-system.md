# Key system

Add `KeySystem` to `Meion:CreateWindow`. Only the key gate is created first: the main window, loader, welcome screen and code after `CreateWindow` wait for acceptance. Cancel closes the gate and returns `nil`, so always guard the result. Keep application startup, downloads and other work **after** that guard.

## One key or a list

```lua
local window = Meion:CreateWindow({
	KeySystem = {
		Key = "your-key",
		GetKeyUrl = "https://your-site.example/get-key",
	},
})
if not window then return end
```

Use `Keys = { "first-key", "second-key" }` instead of `Key` to accept multiple keys. Comparisons are case-sensitive. Input whitespace is trimmed by default. `KeySystem` omitted or `false` preserves normal startup without a gate.

## Bring your own check

The validator owns the check. It may yield, call your server, consult a changing list, or delegate to an existing function. Meion requires an actual boolean: `true` unlocks, `false` stays on the gate. Strings, tables, `nil` and other truthy values do not unlock it.

```lua
local function myKeyCheck(key, context)
	return key == "example-key"
end

local window = Meion:CreateWindow({
	KeySystem = {
		Validate = myKeyCheck,
		GetKeyUrl = "https://your-site.example/get-key",
	},
})
if not window then return end
```

`Validate(key, context)` gets a fresh shallow context copy with `UserId` and `PlaceId`. Supply extra values with `Context = { ... }`. `Validate` takes precedence over `Key` and `Keys`; an unsuccessful remote check never falls back to a local key.

### Server-backed keys and HWID binding

Your backend should validate keys, expiry, revocation and device binding. This example uses an **existing** `validateWithYourServer` function that performs an HTTPS request using your executor's supported request API. No server or request adapter is bundled with Meion.

```lua
local window = Meion:CreateWindow({
	KeySystem = {
		GetKeyUrl = "https://your-site.example/get-key",
		Context = {
			HWID = yourDeviceIdentifier,
		},
		Validate = function(key, context)
			local response = validateWithYourServer(key, context)
			return response.valid == true, response.message, response.code
		end,
		Messages = {
			InvalidKey = "That key wasn't found.",
			HWIDMismatch = "This key is already linked to another device.",
			Expired = "Your key expired. Generate a new one.",
			Revoked = "This key has been disabled.",
			NetworkError = "The key server is offline. Try again later.",
			Timeout = "The server took too long. Please retry.",
		},
	},
})
if not window then return end
```

Meion does **not** collect hardware identifiers or transmit keys itself. Decide what identifier you need, obtain consent where appropriate, and pass it to your own validator. Never embed server secrets in the script or put submitted keys in URL query strings or logs. Only treat an explicitly successful server response as `true`.

## Custom errors

Return `false, message, code` for a rejected key:

```lua
return false, "This key belongs to a different device.", "HWIDMismatch"
```

Message priority is `Messages[code]`, then the returned message, then a built-in default. Supported default codes: `Required`, `InvalidKey`, `HWIDMismatch`, `Expired`, `Revoked`, `NetworkError`, `ValidationError`, `Timeout`. Custom codes work too when accompanied by a message or an entry in `Messages`.

Thrown validator errors are not shown verbatim: they use `ValidationError`, avoiding accidental exposure of server responses or credentials. Concurrent submissions are blocked. Timeout and cancel invalidate pending results, so a late success cannot unlock the window.

## Options and text

| Option | Default | Purpose |
| --- | --- | --- |
| `Key` | none | One fixed string key. |
| `Keys` | none | A table of accepted string values. |
| `Validate` | none | Custom function returning `boolean, message?, code?`. |
| `Context` | none | Extra values passed to the validator. |
| `GetKeyUrl` | none | Link copied by Get key. No automatic navigation; the button is hidden without a link. |
| `Messages` | none | Error code → custom message. |
| `Timeout` | `15` | Seconds before rejecting a pending validation. |
| `Cooldown` | `0.75` | Seconds before retrying after rejection; not a substitute for server rate limits. |
| `MaxLength` | `512` | Maximum submitted key length in bytes. |
| `Trim` | `true` | Trim leading and trailing whitespace. |
| `Text` | defaults | Gate-only wording overrides. |

Use `options.Text` for window-wide wording, or `KeySystem.Text` for gate-only overrides:

```lua
Text = {
	KeyTitle = "Verify access",
	KeyDescription = "Paste the key from your dashboard.",
	KeyLabel = "License key",
	KeyPlaceholder = "License key",
	KeySubmit = "Verify",
	KeyGet = "Copy key link",
	KeyFooter = "Your project",
	KeyChecking = "Contacting server…",
	KeyCopyFailed = "Clipboard unavailable on this executor.",
}
```

The gate uses the main window's close glyph, title/footer hairlines, shared mouse/touch gestures and bounded geometry follower. Drag its title bar with a mouse or touch; it stays on screen and keeps its position when the viewport changes. `options.Title` provides the title when set; otherwise `KeyTitle` is used. Get key is a quiet text action, and the compact Unlock button remains accessible below the scrolling fields. Close cancels validation and returns `nil`.

There is no background polling or permanent frame listener: the geometry follower disconnects after the gate settles or closes. Keys are not saved to disk or reused between windows.

## Security boundary

A client-side gate can be bypassed, even with obfuscation. Fixed keys and lists are convenience checks, not secure authentication. A server-backed validator improves key management but does not make the UI gate tamper-proof. Enforce protected operations on your backend or authoritative game server, never solely in the UI.

## Offline test

`demo/key-system.luau` simulates custom validation without a server. Unlock with `MEION-DEMO` or `SECOND-DEMO`; try `bound`, `expired`, `offline` and any invalid value to test error feedback.

```sh
MEION_DEMO="$PWD/demo/key-system.luau" bash tools/bundle-delta.sh "/sdcard/delta/Scripts/Meion Key Gate.luau"
```

This leaves the default-settings playground unchanged.

For mocked regression checks, run `node tools/test-key-system.mjs` with the optional `luau-web` package available. Set `LUAU_WEB_MODULE` to an external installation's `src/index.js` to avoid adding a project dependency. These checks cover dragging/clamping, validation, cancellation, timeouts and clipboard behavior; visual testing still requires Roblox.
