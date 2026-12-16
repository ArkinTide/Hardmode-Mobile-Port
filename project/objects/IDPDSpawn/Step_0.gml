if(self[$ "hm_throne_gate_deferred1103"]??false) exit;
if lockstep_stop
	exit

if(sprite_index==sprIDPDPortalCharge && current_frame_active && timescale>0) {
    with(instance_create(x+random(96)-48,y+random(96)-48,IDPDPortalCharge)) {
        var _distance=point_distance(x,y,other.x,other.y);
        var _ticks=max(1,ceil(_distance/(2+random(1))));
        direction=point_direction(x,y,other.x,other.y);
        speed=_distance/_ticks*timescale;
        alarm[0]=_ticks+1;
        hm_gate_owner122=other.id;
    }
}