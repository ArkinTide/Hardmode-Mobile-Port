// One-shot Hardmode portrait freeze.
if(scrHMEnabled() && (self[$ "hm_portrait_frozen"]??false)) exit;
if (hm_bomb123) scrHMBombTravel123();
if(!scrHMReadyTick()) exit;
if(!lockstep_stop) scrHMActorCallback("on_step");
