import math
import os
import sys

import png

STROKE = 2.0


def seg(ax, ay, bx, by):
    return ("seg", ax, ay, bx, by)


def circle(cx, cy, r):
    return ("arc", cx, cy, r, None, None)


def arc(cx, cy, r, start, end):
    return ("arc", cx, cy, r, start, end)


def poly(*points, closed=False):
    pairs = list(zip(points[0::2], points[1::2]))
    if closed:
        pairs.append(pairs[0])
    return [seg(*a, *b) for a, b in zip(pairs, pairs[1:])]


def _eye():
    r = (10**2 + 7**2) / (2 * 7)
    edge = math.degrees(math.atan2(12 - (5 + r), 10))
    return [
        arc(12, 5 + r, r, 180 - edge, 360 + edge),
        arc(12, 19 - r, r, -edge, 180 + edge),
        circle(12, 12, 3),
    ]


ICONS = {
    "home": poly(3, 10, 12, 3, 21, 10, 21, 21, 3, 21, closed=True) + poly(9, 21, 9, 14, 15, 14, 15, 21),
    "crosshair": [circle(12, 12, 9), seg(22, 12, 18, 12), seg(6, 12, 2, 12), seg(12, 6, 12, 2), seg(12, 22, 12, 18)],
    "eye": _eye(),
    "user": [circle(12, 8, 4)]
    + [seg(5, 21, 5, 19), arc(9, 19, 4, 180, 270), seg(9, 15, 15, 15), arc(15, 19, 4, 270, 360), seg(19, 19, 19, 21)],
    "sliders": [
        seg(21, 4, 14, 4), seg(10, 4, 3, 4), seg(14, 2, 14, 6),
        seg(21, 12, 12, 12), seg(8, 12, 3, 12), seg(8, 10, 8, 14),
        seg(21, 20, 16, 20), seg(12, 20, 3, 20), seg(16, 18, 16, 22),
    ],
}


def _distance(shape, px, py):
    if shape[0] == "seg":
        _, ax, ay, bx, by = shape
        dx, dy = bx - ax, by - ay
        length_sq = dx * dx + dy * dy
        t = 0.0 if length_sq == 0 else max(0.0, min(1.0, ((px - ax) * dx + (py - ay) * dy) / length_sq))
        return math.hypot(px - (ax + t * dx), py - (ay + t * dy))

    _, cx, cy, r, start, end = shape
    ring = abs(math.hypot(px - cx, py - cy) - r)
    if start is None:
        return ring
    angle = math.degrees(math.atan2(py - cy, px - cx))
    if (angle - start) % 360 <= (end - start) % 360:
        return ring
    ends = [(cx + r * math.cos(math.radians(a)), cy + r * math.sin(math.radians(a))) for a in (start, end)]
    return min(math.hypot(px - ex, py - ey) for ex, ey in ends)


def render(shapes, size, stroke=STROKE):
    scale = size / 24
    pixels = bytearray(size * size * 4)
    for y in range(size):
        for x in range(size):
            gx, gy = (x + 0.5) / scale, (y + 0.5) / scale
            d = min(_distance(s, gx, gy) for s in shapes)
            coverage = max(0.0, min(1.0, (stroke / 2 - d) * scale + 0.5))
            i = (y * size + x) * 4
            pixels[i : i + 3] = b"\xff\xff\xff"
            pixels[i + 3] = round(coverage * 255)
    return pixels


def main():
    out_dir = sys.argv[1]
    size = int(sys.argv[2]) if len(sys.argv) > 2 else 64
    os.makedirs(out_dir, exist_ok=True)
    for name, shapes in ICONS.items():
        path = os.path.join(out_dir, f"{name}.png")
        png.write_rgba(path, size, size, render(shapes, size))
        print(path)


if __name__ == "__main__":
    main()
