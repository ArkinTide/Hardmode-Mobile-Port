raddrop = 13
max_hp = 70
meleedamage = 0
size = 2

// Area overrides are not applied to direct native draws. Use the b25 skin per instance.
hm_police_skin121 = scrHMEnabled() && scrHMPoliceArea107(GameCont.area)
spr_idle = hm_police_skin121 ? sprHM_areas_city_area_49 : sprGoldTankIdle
spr_walk = hm_police_skin121 ? sprHM_areas_city_area_50 : sprGoldTankWalk
spr_hurt = hm_police_skin121 ? sprHM_areas_city_area_52 : sprGoldTankHurt
spr_dead = hm_police_skin121 ? sprHM_areas_city_area_51 : sprGoldTankDead
sprite_index = spr_idle

event_inherited()
if scrHMEnabled() {
    team = team_popo
    if (scrHMPoliceArea107(GameCont.area) && GameCont.loops<3) raddrop=0
}
hitid = HitId.GoldenSnowTank
corpse = false

snd_hurt = sndGoldTankHurt
snd_dead = sndGoldTankDead

alarm[1] = 120 + random(10)

ammo = 0
gunangle = random_angle

spr_shadow = shd32
spr_shadow_y = 3

rest = 0
wave = 0