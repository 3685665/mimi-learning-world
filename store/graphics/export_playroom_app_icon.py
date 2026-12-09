"""Export playroom ABC app icon with transparent corner whites."""

from __future__ import annotations

import json
import re
from collections import deque
from pathlib import Path

from PIL import Image, ImageFilter

ROOT = Path(__file__).resolve().parents[2]
SRC_JPG = (
    ROOT
    / "assets/branding/app_icon_variants/world_theme/mimi_world_icon_09_playroom_abc.jpg"
)
MASTER_PNG = ROOT / "assets/branding/app_icon.png"
SIBLING_PNG = SRC_JPG.with_suffix(".png")
STORE_512 = Path(__file__).resolve().parent / "icon-512.png"
MASTER_SIZE = 1024

ANDROID_SIZES = {
    "mipmap-mdpi": 48,
    "mipmap-hdpi": 72,
    "mipmap-xhdpi": 96,
    "mipmap-xxhdpi": 144,
    "mipmap-xxxhdpi": 192,
}


def _is_corner_white(r: int, g: int, b: int, tolerance: int) -> bool:
    return r >= 255 - tolerance and g >= 255 - tolerance and b >= 255 - tolerance


def flood_clear_corner_whites(img: Image.Image, tolerance: int = 28) -> Image.Image:
    """Remove white regions connected to image corners (rounded-icon letterboxing)."""
    rgba = img.convert("RGBA")
    w, h = rgba.size
    pixels = rgba.load()
    seeds = [(0, 0), (w - 1, 0), (0, h - 1), (w - 1, h - 1)]
    seen: set[tuple[int, int]] = set()
    q: deque[tuple[int, int]] = deque()

    for sx, sy in seeds:
        if _is_corner_white(*pixels[sx, sy][:3], tolerance):
            q.append((sx, sy))
            seen.add((sx, sy))

    while q:
        x, y = q.popleft()
        r, g, b, _ = pixels[x, y]
        pixels[x, y] = (r, g, b, 0)
        for nx, ny in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
            if nx < 0 or ny < 0 or nx >= w or ny >= h:
                continue
            if (nx, ny) in seen:
                continue
            pr, pg, pb, _ = pixels[nx, ny]
            if _is_corner_white(pr, pg, pb, tolerance):
                seen.add((nx, ny))
                q.append((nx, ny))

    return rgba


def square_crop(img: Image.Image) -> Image.Image:
    w, h = img.size
    side = min(w, h)
    left = (w - side) // 2
    top = (h - side) // 2
    return img.crop((left, top, left + side, top + side))


def resize_rgba(img: Image.Image, size: int) -> Image.Image:
    return img.resize((size, size), Image.Resampling.LANCZOS)


def write_android_mipmaps(icon: Image.Image) -> None:
    res = ROOT / "android/app/src/main/res"
    for folder, px in ANDROID_SIZES.items():
        out_dir = res / folder
        out_dir.mkdir(parents=True, exist_ok=True)
        scaled = resize_rgba(icon, px)
        scaled.save(out_dir / "ic_launcher.png", "PNG", optimize=True)


def write_ios_appiconset(icon: Image.Image) -> None:
    base = ROOT / "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    manifest = json.loads((base / "Contents.json").read_text(encoding="utf-8"))
    scale_re = re.compile(r"^(\d+)x$")
    for entry in manifest.get("images", []):
        name = entry.get("filename")
        if not name:
            continue
        size_txt = entry.get("size", "60x60").split("x")[0]
        scale_txt = entry.get("scale", "1x")
        m = scale_re.match(scale_txt)
        scale = int(m.group(1)) if m else 1
        px = int(float(size_txt) * scale)
        out = resize_rgba(icon, px)
        out.save(base / name, "PNG", optimize=True)


def write_macos_appiconset(icon: Image.Image) -> None:
    base = ROOT / "macos/Runner/Assets.xcassets/AppIcon.appiconset"
    if not (base / "Contents.json").is_file():
        return
    manifest = json.loads((base / "Contents.json").read_text(encoding="utf-8"))
    scale_re = re.compile(r"^(\d+)x$")
    for entry in manifest.get("images", []):
        name = entry.get("filename")
        if not name:
            continue
        size_txt = entry.get("size", "512x512").split("x")[0]
        scale_txt = entry.get("scale", "1x")
        m = scale_re.match(scale_txt)
        scale = int(m.group(1)) if m else 1
        px = int(float(size_txt) * scale)
        resize_rgba(icon, px).save(base / name, "PNG", optimize=True)


def write_windows_ico(icon: Image.Image) -> None:
    ico_path = ROOT / "windows/runner/resources/app_icon.ico"
    ico_path.parent.mkdir(parents=True, exist_ok=True)
    sizes = [(16, 16), (32, 32), (48, 48), (256, 256)]
    frames = [resize_rgba(icon, s[0]) for s in sizes]
    frames[0].save(
        ico_path,
        format="ICO",
        sizes=sizes,
        append_images=frames[1:],
    )


def main() -> None:
    if not SRC_JPG.is_file():
        raise SystemExit(f"Missing source: {SRC_JPG}")

    raw = Image.open(SRC_JPG)
    cropped = square_crop(raw)
    transparent = flood_clear_corner_whites(cropped)
    transparent = transparent.filter(
        ImageFilter.UnsharpMask(radius=0.8, percent=105, threshold=3)
    )

    master = resize_rgba(transparent, MASTER_SIZE)
    master.save(MASTER_PNG, "PNG", optimize=True)
    master.save(SIBLING_PNG, "PNG", optimize=True)

    store = resize_rgba(transparent, 512)
    store.save(STORE_512, "PNG", optimize=True)

    write_android_mipmaps(master)
    write_ios_appiconset(master)
    write_macos_appiconset(master)
    write_windows_ico(master)

    print("wrote", MASTER_PNG)
    print("wrote", SIBLING_PNG)
    print("wrote", STORE_512)
    print("wrote Android mipmap/ic_launcher.png (5 densities)")
    print("wrote iOS + macOS AppIcon.appiconset")
    print("wrote windows/runner/resources/app_icon.ico")


if __name__ == "__main__":
    main()