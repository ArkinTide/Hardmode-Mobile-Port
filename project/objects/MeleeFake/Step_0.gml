// One-shot Hardmode portrait freeze.
if(scrHMEnabled() && (self[$ "hm_portrait_frozen"]??false)) exit;
if lockstep_stop
	exit


scrTarget()

var _wakeup_call;

if hp < max_hp || !instance_number(enemy) || (instance_exists(target) && scrTargetIsVisible(target, 64, true) && !instance_exists(Portal)) {
	_wakeup_call = true
}
else _wakeup_call = false

if _wakeup_call {
	var _object = self.__get_spawn_enemy_object()
	snd_play(sndAssassinGetUp)
	instance_create(x, y, _object)
	instance_destroy(id, false)
	exit
}

// The full sequence is one prone assassin blinking. Do not advance
// a hit flash as though it were a frame of the sleeping animation.
if (object_index == MeleeFake) {
    if (sprite_index == spr_idle) {
        image_speed = 0
        scrFirstFrameAnim(0.4)
        image_index = image_index mod image_number
    }
} else {
    scrFirstFrameAnim(0.4)
}
