snd_play(sndExplosionL)

var _police121 = self[$ "hm_police_skin121"] ?? false
var _gold121 = scrHMEnabled() && (_police121 || sprite_index == sprGoldTankExplode)
if _gold121 {
    with instance_create(x,y,PopoExplosion) {
        team = team_popo
        hitid = other.hitid
    }
} else repeat (3) {
    instance_create(x + orandom(4), y + orandom(4), Explosion)
}

with instance_create(x, y, Corpse) {
    size = 2
    sprite_index = sprSnowTankDead
    if _police121 {
        sprite_index = sprHM_areas_city_area_51
    } else if other.sprite_index == sprGoldTankExplode {
        sprite_index = sprGoldTankDead
    }
}

instance_destroy()

if !_gold121 repeat 5 {
    with (instance_create(x, y, GroundFlame)) {
	    move_contact_solid(random_angle, 8 + random(16))
	}
}