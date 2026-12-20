"""Verify the private sleeping-assassin frames before compiling. Requires Pillow."""
from hashlib import sha256
from pathlib import Path
import argparse
import re

from PIL import Image

EXPECTED = "a4c4a07ccf7cb98d2c82d541539c179c35f3f7afcec9c939f5b91cb0fc27351f"


def paths(folder):
    yy = (folder / "sprMeleeFake.yy").read_text(encoding="utf-8-sig")
    frame_ids = re.findall(r'"\$GMSpriteFrame"[^}]*?"(?:%Name|name)"\s*:\s*"([0-9a-f-]{36})"', yy)
    if len(set(frame_ids)) != 14 or len(frame_ids) != 14:
        raise ValueError("Expected 14 ordered frames")
    return [folder / (key + ".png") for key in frame_ids]


def rgba(path):
    with Image.open(path) as image:
        if image.size != (24, 24):
            raise ValueError(f"Wrong frame size in {path}")
        frame = image.convert("RGBA")
        # Transparent pixels need not preserve RGB across texture packers.
        return Image.alpha_composite(Image.new("RGBA", frame.size), frame).tobytes()


def verify(files):
    data = b"".join(map(rgba, files))
    if sha256(data).hexdigest() != EXPECTED:
        raise ValueError("Damaged or out-of-order sleeping-assassin art. Supply matching private frames.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, help="Optional intact sprMeleeFake directory to restore from")
    args = parser.parse_args()
    dest = Path(__file__).resolve().parent / "project/sprites/sprMeleeFake"
    composite = paths(dest)
    layers = []
    for path in composite:
        layer, = (dest / "layers" / path.stem).glob("*.png")
        layers.append(layer)
    if args.source:
        original = paths(args.source)
        verify(original)
        for src, dst, layer in zip(original, composite, layers):
            png = src.read_bytes()
            dst.write_bytes(png)
            layer.write_bytes(png)
    verify(composite)
    verify(layers)
    print("Verified 14 sleeping-assassin frames and 14 matching source layers.")


if __name__ == "__main__":
    main()
