if(scrHMEnabled() && (self[$ "hm_dog_native_intro1116"]??false) && hm_dog_open1116<11) {alarm[1]=1;exit;}
if ammo > 0 {
    spr_hurt = sprScrapBossHurtSpin
    snd_play(sndEnemyFire)
    ammo -= 1
    alarm[1] = 5
    sprite_index = spr_fire
    walk = 0
    
	scrTarget()
    
	if instance_exists(target)
		motion_add(mcr_target_direction + turn * 80, (0.3) * timescale)
	
    var _hardmode = scrHMEnabled()
    // Retail PC rolls each slot of a 6 + 2*Loop ring independently.
    var count = 6 + GameCont.loops * (_hardmode ? 2 : 1)
    var step = 360 / count
    repeat count {
        if (!_hardmode || random(18) > 1) {
            var _bounce = _hardmode && random(5) >= 1
            var _type = _bounce ? LHBouncer : EnemyBullet1
            with instance_create(x + lengthdir_x(24, gunangle), y + lengthdir_y(16, gunangle), _type) {
                hitid = other.hitid
                creator = other.id
                motion_add(other.gunangle, 2 * timescale)
                image_angle = direction
                team = other.team
                if (_bounce) scrHMBigDogShots105()
            }
        }
        gunangle += step
    }
    gunangle += 4 * turn
}
else {
    spr_hurt = sprScrapBossHurt
    spr_idle = sprScrapBossStop
    image_index = 0
    sprite_index = spr_idle
    alarm[0] = 20
}