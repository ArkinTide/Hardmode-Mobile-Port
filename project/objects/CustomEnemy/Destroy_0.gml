if(instance_exists(HMGameplayTest) && (self[$ "hm_natural_extra122"]??false)) show_debug_message("AUDIT122 DESTROY "+hm_extra_kind+" "+json_stringify(debug_get_callstack(14)));
if(instance_exists(HMGameplayTest)) show_debug_message("HARDMODE ACTOR DESTROY "+json_stringify({name:name,hp:hp,tick:HMGameplayTest.ticks,x:x,y:y}));
scrHMActorCallback("on_destroy");event_inherited();scrHMActorCleanup();
