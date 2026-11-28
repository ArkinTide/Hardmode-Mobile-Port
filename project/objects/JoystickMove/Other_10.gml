event_inherited()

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
