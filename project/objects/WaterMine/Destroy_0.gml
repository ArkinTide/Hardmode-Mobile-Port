with instance_create(x, y, WaterMineExplode) {
	image_xscale = other.image_xscale
	mine_team = other.team
}

if (scrHMEnabled()) repeat (10) instance_create(x, y, Bubble)

snd_play(sndOasisDeath)
