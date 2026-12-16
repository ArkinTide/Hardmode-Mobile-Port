if lockstep_stop
	exit

if image_index >= 3 && image_speed > 0 {
	depth = -7
}

if image_index >= 9 && !explode {
	explode = true
	if (scrHMEnabled()) {
		with (instance_create(x, y - 12, Explosion)) hitid = HitId.Mine

		// Desktop Hardmode's MineExplosion uses ten neutral AllyBullets.
		var _angle = random_angle
		var _speed = (scr_skill_get(mut_euphoria) ? 6.4 : 8) * timescale
		repeat (10) {
			with (instance_create(x, y - 6, AllyBullet)) {
				motion_add(_angle, _speed)
				image_angle = direction
				team = other.mine_team
				hitid = HitId.Mine
				sprite_index = sprFireBall
			}
			_angle += 36
		}
		snd_play(sndOasisExplosion)
		instance_destroy()
		exit
	}

	instance_create(x + orandom(3), y + orandom(3) - 8, Explosion)
	
	repeat (12) instance_create(x, y, Bubble)
	
	var ang = random_angle
	
	repeat 16 {
		// we don't talk about it
	    with instance_create(x, y - 12, EnemyBullet3) {
	        motion_add(ang, (5 + random(7)) * timescale)
	        image_angle = direction
	        team = -1
	    }
		
	    ang += 360 / 16
	}
	
	snd_play(sndOasisExplosion)
	
	instance_destroy()
	
	depth = 0
}
