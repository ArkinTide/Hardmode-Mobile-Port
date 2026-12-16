// One-shot Hardmode portrait freeze.
if(scrHMEnabled() && (self[$ "hm_portrait_frozen"]??false)) exit;
if lockstep_stop
	exit

// Only converted gold-tank rockets retain the stock JockRocket motion.
if (self[$ "hm_gold_tank_rocket122"] ?? false) {
    event_perform_object(Rocket, ev_step, ev_step_normal)
    exit
}
if active = 1 {
    instance_create(x, y, Smoke)
    if speed < (12) * timescale speed += (1) * timescale
}