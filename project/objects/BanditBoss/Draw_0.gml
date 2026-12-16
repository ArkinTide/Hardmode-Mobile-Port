// NTT swimming owns the cropped body renderer.
if(scrHMEnabled() && (self[$ "swimming"]??false)) exit;
if lockstep_stop
	exit

// The native and extra variants share one body draw. The weapon is a separate layer.
var _body=sprite_index;
if(scrHMEnabled() && (self[$ "hm_extra_kind"]??"")=="snowbandit") {
    _body=scrHMSnowBigBanditSkin120(_body);
    if(!array_contains(global.hm_module_vars[$ "mod:arkintide"].hm_snow_big_bandit_sprites,_body)
       && _body!=spr_dead) _body=sprSnowBigBanditIdle;
}
if(gunangle<=180) draw_sprite_ext(sprBanditBossGun,-1,x+lengthdir_x(-wkick,gunangle),y+lengthdir_y(-wkick,gunangle),1,right,gunangle,c_white,1);
draw_sprite_ext(_body,-1,x,y,right,1,0,c_white,1);
if(gunangle>180) draw_sprite_ext(sprBanditBossGun,-1,x+lengthdir_x(-wkick,gunangle),y+lengthdir_y(-wkick,gunangle),1,right,gunangle,c_white,1);
