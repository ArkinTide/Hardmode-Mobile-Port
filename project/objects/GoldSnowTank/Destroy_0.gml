speed = 0
event_inherited()
scrDrop(50, 0)
scrDrop(50, 0)
with instance_create(x, y, SnowTankExplode) {
    size = other.size
    mask_index = other.mask_index
    hm_police_skin121 = other.hm_police_skin121
    sprite_index = hm_police_skin121 ? sprHM_areas_city_area_53 : sprGoldTankExplode
    hitid = other.hitid
    right = other.right
    image_xscale = other.right
}