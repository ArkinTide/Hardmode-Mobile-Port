"""Apply the Hardmode 1.1.8 touch and timing changes to the maintained project."""

from pathlib import Path


ROOT = Path(__file__).resolve().parent
PROJECT = ROOT / "project"


def read(path):
    return path.read_text(encoding="utf-8")


def replace(text, before, after):
    if after in text and before not in text:
        return text
    if text.count(before) != 1:
        raise ValueError(f"Expected one Hardmode 1.1.7 anchor: {before[:80]!r}")
    return text.replace(before, after)


def append(text, added):
    return text if added.strip() in text else text.rstrip() + "\n\n" + added.rstrip() + "\n"


def write(path, text):
    original = path.read_bytes()
    encoding = (text.replace("\n", "\r\n") if b"\r\n" in original else text).encode("utf-8")
    if original != encoding:
        path.write_bytes(encoding)


def apply():
    edits = {}
    move_create = PROJECT / "objects/JoystickMove/Create_0.gml"
    edits[move_create] = read(move_create).replace("current_move_direction_time = 0\n\n", "")
    move = PROJECT / "objects/JoystickMove/Other_10.gml"
    original = read(move)
    if "scrHMTouchStrength1108" not in original:
        if "current_move_direction_time" not in original or "device_mouse_check_button_released" not in original:
            raise ValueError("Unrecognized movement joystick")
    edits[move] = """event_inherited()

if (instance_exists(MenuOptions) || UberCont.opt_keyboard || UberCont.opt_gamepad) exit;

var _slot = global.index;
KeyCont.moving[_slot] = 0;
KeyCont.hold_east[_slot] = false;
KeyCont.hold_west[_slot] = false;
KeyCont.hold_sout[_slot] = false;
KeyCont.hold_nort[_slot] = false;

// Some mobile focus changes drop a touch without a release event.
if (index != -1 && !device_mouse_check_button(index, mb_left)) index = -1;
if (index == -1) index = get_nearest_touch(rad);
if (index != -1) {
    var _mx = device_mouse_x_to_gui(index), _my = device_mouse_y_to_gui(index);
    dis = point_distance(x, y, _mx, _my);
    var _strength = scrHMTouchStrength1108(dis, rad);
    if (_strength > 0) {
        dir = point_direction(x, y, _mx, _my);
        KeyCont.dir_move[_slot] = dir;
        KeyCont.moving[_slot] = _strength;
        KeyCont.hold_east[_slot] = _mx > x;
        KeyCont.hold_west[_slot] = _mx < x;
        KeyCont.hold_sout[_slot] = _my > y;
        KeyCont.hold_nort[_slot] = _my < y;
    }
} else dis = 0;

if (UberCont.opt_hiddensticks) image_alpha = lerp(image_alpha, (index != -1) * 0.2, 0.4);
"""

    player = PROJECT / "objects/Player/Step_0.gml"
    source = read(player)
    walk = "\t\tif (speed < _maxspeed) {\n\t\t\tif (KeyCont.precisemovement[index]) {"
    steer = """\t\tif (KeyCont.touch[index] && KeyCont.precisemovement[index]) {
            scrHMTouchSteer1108(_maxspeed, _movspeed * timescale, KeyCont.moving[index], KeyCont.dir_move[index]);
        }
        else if (speed < _maxspeed) {
\t\t\tif (KeyCont.precisemovement[index]) {"""
    source = replace(source, walk, steer)
    legacy_aim = "if (KeyCont.aimassist[index] && scr_weapon_get_type(wep) != Ammo.None && !scr_weapon_has_assist_disabled(wep) && can_aim) {"
    touch_aim = """if (KeyCont.touch[index] && !UberCont.opt_aimbot) {
    if (KeyCont.aimassist[index] && scr_weapon_get_type(wep) != Ammo.None
        && !scr_weapon_has_assist_disabled(wep) && can_aim) gunangle = scrHMTouchAim1108();
    else {
        aimassist_target = noone;
        hm_touch_aim_cooldown1108 = 0;
    }
}
else """ + legacy_aim
    if touch_aim not in source:
        source = replace(source, legacy_aim, touch_aim)
    edits[player] = source

    gml = PROJECT / "scripts/scrHMMobile/scrHMMobile.gml"
    edits[gml] = append(read(gml), read(ROOT / "native/input1108.gml"))
    for relative in ("native/clock1117.gml", "project/scripts/scrHMClock1117/scrHMClock1117.gml"):
        clock = ROOT / relative
        original = read(clock)
        if "_state.retry" not in original:
            region_first = original.index("function scrHMClockBudget1117(")
            region_last = original.index("\nfunction scrHMClockSafe1117(", region_first)
            budget = original[region_first:region_last]
            budget = replace(budget, "probe:false,rate:_target", "probe:false,retry:5,rate:_target")
            budget = replace(budget, "    if(_state.limited) {", '    _state.retry = _state[$ "retry"] ?? 5;\n    if(_state.limited) {')
            budget = replace(budget, "if(_state.cool>=5)", "if(_state.cool>=_state.retry)")
            budget = replace(budget, "            _state.limited=true;_state.probe=false;_state.hot=0;_state.cool=0;",
                "            _state.retry=_state.probe?min(20,_state.retry*2):5;\n            _state.limited=true;_state.probe=false;_state.hot=0;_state.cool=0;")
            budget = replace(budget, "else if(_state.cool>=1.5) _state.probe=false;",
                "else if(_state.cool>=1.5) {_state.probe=false;_state.retry=5;}")
            original = original[:region_first] + budget + original[region_last:]
        edits[clock] = original

    tests = PROJECT / "scripts/scrHMGameplayTests/scrHMGameplayTests.gml"
    source = read(tests)
    call = "        scrHMGameplayControl1108();"
    if call not in source:
        source = replace(source, "        scrHMGameplayRuntime1116();", "        scrHMGameplayRuntime1116();\n" + call)
    edits[tests] = append(source, read(ROOT / "tests/controls1108.gml"))

    for path, text in edits.items():
        write(path, text)


if __name__ == "__main__":
    apply()
