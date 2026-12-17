from PIL import Image
from pathlib import Path

# Mobile art for the three IGOTGUNZ v9 definitions without their own PNG.
# One cell is one native pixel. The grip and barrel line up with the draw pivot.
WEAPON_ART = {
    "hyperwrench.png": (4, 7, """
....................####.....
..................##WWWW#....
.................#WCBB###....
................#WCBK#.......
..............###CBK#....##..
..############CK#BBK####WCK#.
.#SSBBBCBWWWWWWC#KBCWWWCCBK#.
.#KBBKBBKBBKBBKB#KKBCCBBBK#..
.#SKKKKKKKKKKKSK#DKKBBBBK#...
..############DK#DDKKKK##....
..............###KDD###......
.................###.........
"""),
    "burstpistol.png": (2, 4, """
...##........#..
..#SS########S#.
.##WWWWWWWWWWW##
#SSKKASASKKKKKW#
#KDDDADADSSSSSS#
.##KDDS########.
..#RK##D#.......
.#RR#..#........
.#DK#...........
.###............
"""),
    "splinterwavegun.png": (4, 6, """
...................####.
..............#####WSW#.
..........####WWWWWSSS#.
....#####WWSKKK########.
..##WWWWWSKK#...........
.#RRAAAWKKSS##########..
#RRRDRRDAAWWWWWWWWWWWS#.
#DDDKKKAKKSS##########..
.###RRK#SSKK#...........
...#DK#.##WSKKK########.
...###....####WWWWWSSS#.
..............#####WSW#.
...................####.
"""),
}
COLORS = dict(zip("#WSCBKDRA", (
    "080811", "ffffff", "90a8af", "45efff", "2276eb", "344355", "202236", "9e5737", "ffc646"
)))

def generate(directory):
    for name, (ox, oy, pixels) in WEAPON_ART.items():
        rows = pixels.strip().splitlines()
        im = Image.new("RGBA", (max(map(len, rows)),len(rows)))
        for y,row in enumerate(rows):
            for x,c in enumerate(row):
                if c != ".":
                    im.putpixel((x,y),tuple(bytes.fromhex(COLORS[c]))+(255,))
        assert im.getpixel((ox,oy))[3]
        im.save(directory/name)
