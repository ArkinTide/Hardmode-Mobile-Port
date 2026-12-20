"""Read a compiled GameMaker sprite back from its packed atlas, including trimming."""
from pathlib import Path
import hashlib, io, struct, sys, zipfile
from PIL import Image
from verify_assassin import EXPECTED
from package_fonts import chunks

def sprite(vm, name="sprMeleeFake"):
    tables = chunks(vm)
    u32 = lambda p: struct.unpack_from("<I", vm, p)[0]
    table = tables[b"SPRT"][0]
    for i in range(u32(table)):
        ptr = u32(table + 4 + i * 4)
        s = u32(ptr)
        if vm[s:vm.index(0, s)].decode() == name:
            break
    else:
        raise ValueError(name)
    assert (u32(ptr + 4), u32(ptr + 8), u32(ptr + 48), u32(ptr + 52)) == (24, 24, 12, 12)
    assert u32(ptr + 84) == 14
    pages, result = {}, []
    for i in range(14):
        page_item = u32(ptr + 88 + i * 4)
        sx, sy, sw, sh, x, y, w, h, bw, bh, page = struct.unpack_from("<10Hh", vm, page_item)
        assert (bw, bh) == (24, 24) and (w, h) == (sw, sh)
        if page not in pages:
            tex = u32(tables[b"TXTR"][0] + 4 + page*4)
            pos, size = u32(tex + 24), u32(tex + 8)
            pages[page] = Image.open(io.BytesIO(vm[pos:pos+size])).convert("RGBA")
        frame = Image.new("RGBA", (24, 24))
        frame.alpha_composite(pages[page].crop((sx, sy, sx+sw, sy+sh)), (x, y))
        result.append(frame)
    return result

def digest(frames):
    return hashlib.sha256(b"".join(im.tobytes() for im in frames)).hexdigest()

def read(path):
    if path.suffix == ".win":
        return sprite(path.read_bytes())
    if path.suffix == ".png":
        img = Image.open(path).convert("RGBA")
        assert img.size == (336,24)
        return [Image.alpha_composite(Image.new("RGBA", (24,24)), img.crop((i*24,0,i*24+24,24))) for i in range(14)]
    with zipfile.ZipFile(path) as z:
        key, = [n for n in z.namelist() if n.endswith(("/game.droid","/game.ios"))]
        return sprite(z.read(key))

if __name__ == "__main__":
    for path in map(Path, sys.argv[1:]):
        result = digest(read(path))
        print(path.name, result)
        if result != EXPECTED:
            raise ValueError("Sleeping-assassin texture mismatch in "+path.name)
