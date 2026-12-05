#!/usr/bin/env python3

import argparse
import re
import urllib.parse
import urllib.request
from pathlib import Path


DEFAULTS = [
    "lucide:house",
    "lucide:settings-2",
    "lucide:shield-check",
    "solar:widget-2-linear",
    "solar:home-2-linear",
    "solar:key-linear",
]


def main():
    parser = argparse.ArgumentParser(description="Download named icon PNGs.")
    parser.add_argument("icons", nargs="*", default=DEFAULTS)
    parser.add_argument("--output", type=Path, default=Path(__file__).resolve().parents[1] / "assets/icons")
    args = parser.parse_args()
    for icon in args.icons:
        match = re.fullmatch(r"(lucide|solar):([a-z0-9-]+)", icon)
        if not match:
            parser.error(f"expected lucide:name or solar:name, got {icon!r}")
        pack, name = match.groups()
        svg = f"https://api.iconify.design/{pack}/{name}.svg?color=%23ffffff&width=64&height=64"
        url = "https://wsrv.nl/?url=" + urllib.parse.quote(svg, safe="") + "&output=png"
        with urllib.request.urlopen(url, timeout=45) as response:
            data = response.read(262145)
        if not 24 <= len(data) <= 262144 or data[:8] != b"\x89PNG\r\n\x1a\n":
            raise ValueError(f"Invalid PNG response for {icon}")
        destination = args.output / pack / f"{name}.png"
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(data)
        print(f"saved {icon}: {destination}")


if __name__ == "__main__":
    main()
