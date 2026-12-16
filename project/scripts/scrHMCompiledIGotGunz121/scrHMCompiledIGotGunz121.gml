// IGotGunz/Armageddon Cannon.wep.gml::__load
function hm_IGotGunz_Armageddon_Cannon_wep_gml___load() {

}

// IGotGunz/Armageddon Cannon.wep.gml::init
function hm_IGotGunz_Armageddon_Cannon_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/armageddon cannon"].sprite = sprNukeLauncher;
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_name
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_name() {
return "ARMAGEDDON CANNON";
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_sprt
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/armageddon cannon"].sprite;
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_type
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_type() {
return 4;
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_auto
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_load
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_load() {
return 300;
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_cost
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_cost() {
return 99;
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_swap
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_swap() {
return sndSwapExplosive;
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_area
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_area() {
return (- 1);
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_text
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_text() {
return "SEE YOU ALL IN HELL";
;
}

// IGotGunz/Armageddon Cannon.wep.gml::weapon_fire
function hm_IGotGunz_Armageddon_Cannon_wep_gml_weapon_fire() {
scrHMSoundPlay(sndNukeFire);
;
scrHMWeaponPost(8, 0, 0);
;
{ var __hm_with1 = scrHMInstances(Floor), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
if ((instance_exists(id) && (irandom(3) == 1))) {
{
var __hm_other4=scrHMOther(other);
strdtm = __hm_other4.team;
;
scrHMSoundPlay(sndExplosion);
;
armatime = (90 + irandom(90));
;
}
}
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Armageddon Cannon.wep.gml::step
function hm_IGotGunz_Armageddon_Cannon_wep_gml_step() {
{ var __hm_with1 = scrHMInstances(Floor), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
if ((!scrHMVariableExists(id, "armatime"))) {
armatime = (- 1);
}
if ((!scrHMVariableExists(id, "armagain"))) {
armagain = 1;
}
if ((armatime > (- 1))) {
armatime -= 1;
}
if ((armatime == 0)) {
{
repeat (5) {
{ var __hm_with4 = scrHMInstances(instance_create((x + random_range((- 8), 8)), (y + random_range((- 8), 8)), GreenExplosion)), __hm_break6=false;
for (var __hm_index5=0; __hm_index5<array_length(__hm_with4); ++__hm_index5) {
if(instance_exists(__hm_with4[__hm_index5])) with (__hm_with4[__hm_index5]) {
{
var __hm_other7=scrHMOther(other);
team = __hm_other7.strdtm;
;
damage = 999999;
;
}
}
if(__hm_break6) break;
}}
}
if ((armagain > 0)) {
{
armagain -= 1;
;
armatime = (50 + irandom(25));
;
}
}
}
}
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Assault Cracker.wep.gml::__load
function hm_IGotGunz_Assault_Cracker_wep_gml___load() {

}

// IGotGunz/Assault Cracker.wep.gml::init
function hm_IGotGunz_Assault_Cracker_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/assault cracker"].sprite = scrHMIGotGunzSpriteWeapon121("Assault Cracker.png", 4, 6);
;
global.hm_module_vars[$ "weapon:igotgunz/assault cracker"].sprbullet = scrHMIGotGunzSprite121("CrackerBullet.png", 2, 8, 8);
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_name
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_name() {
return "ASSAULT CRACKER";
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_sprt
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/assault cracker"].sprite;
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_type
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_auto
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_load
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_load() {
return 23;
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_cost
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_cost() {
return 9;
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_swap
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_area
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_area() {
return 8;
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_text
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_text() {
return "SEE THEM BURST";
;
}

// IGotGunz/Assault Cracker.wep.gml::weapon_fire
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Assault_Cracker_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 7, []);
}
function hm_IGotGunz_Assault_Cracker_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Assault_Cracker_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Assault Cracker.wep.gml:34
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Assault Cracker.wep.gml:57
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Assault Cracker.wep.gml:57
_hm.wait_ticks=max(0,3); _hm.pc=3; return;
break;
case 5: // IGotGunz/Assault Cracker.wep.gml:38
{
scrHMWeaponPost(6, (- 6), 8);
;
scrHMSoundPitchVolume(sndFlakCannon, 2.2, 1);
;
{ var __hm_with2 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
speed = (10) * timescale;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 5), 5) * __hm_other5.accuracy));
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/assault cracker"].sprbullet;
;
mask_index = mskFlakBullet;
;
damage = 6;
;
typ = 1;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
on_hit = scrHMScriptRef(hm_IGotGunz_Assault_Cracker_wep_gml_crackhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Assault_Cracker_wep_gml_crackwall);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Assault_Cracker_wep_gml_crackdraw);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Assault_Cracker_wep_gml_crackdest);
;
on_step = scrHMScriptRef(hm_IGotGunz_Assault_Cracker_wep_gml_crackstep);
;
}
}
if(__hm_break4) break;
}}
}
_hm.pc=4;
break;
case 6: // IGotGunz/Assault Cracker.wep.gml:36
_hm.pc = (instance_exists(_hm.scope)) ? 5 : 2;
break;
case 1: // IGotGunz/Assault Cracker.wep.gml:34
_hm.pc=(_hm.vars.__hm_repeat1>0)?6:0;
break;
case 7: // IGotGunz/Assault Cracker.wep.gml:34
_hm.vars.__hm_repeat1=round(3); _hm.pc=1;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Assault Cracker.wep.gml::crackdraw
function hm_IGotGunz_Assault_Cracker_wep_gml_crackdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Assault Cracker.wep.gml::crackstep
function hm_IGotGunz_Assault_Cracker_wep_gml_crackstep() {
if ((irandom(3) == 1)) {
instance_create(x, y, Smoke);
}
}

// IGotGunz/Assault Cracker.wep.gml::crackhit
function hm_IGotGunz_Assault_Cracker_wep_gml_crackhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Assault Cracker.wep.gml::crackwall
function hm_IGotGunz_Assault_Cracker_wep_gml_crackwall() {
instance_destroy();
;
}

// IGotGunz/Assault Cracker.wep.gml::crackdest
function hm_IGotGunz_Assault_Cracker_wep_gml_crackdest() {
scrHMSoundPitchVolume(sndFlakExplode, 2, 1);
;
for (i = 0; (i <= 240); i += 80) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.direction + __hm_other4.i) + random_range((- 30), 30));
;
image_angle = direction;
;
speed = (12) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Assault Flak Cannon.wep.gml::__load
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml___load() {

}

// IGotGunz/Assault Flak Cannon.wep.gml::init
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/assault flak cannon"].sprite = scrHMIGotGunzSpriteWeapon121("AssaultFlakCannon.png", 2, 3);
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_name
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_name() {
return "ASSAULT FLAK CANNON";
;
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_sprt
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/assault flak cannon"].sprite;
;
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_type
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_type() {
return 2;
;
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_auto
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_load
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_load() {
return 32;
;
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_cost
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_cost() {
return 6;
;
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_swap
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_swap() {
return sndSwapShotgun;
;
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_area
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_area() {
return 11;
;
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_text
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_text() {
return "HEAVY IMPACT";
;
}

// IGotGunz/Assault Flak Cannon.wep.gml::weapon_fire
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 6, []);
}
function hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Assault_Flak_Cannon_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Assault Flak Cannon.wep.gml:33
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Assault Flak Cannon.wep.gml:48
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Assault Flak Cannon.wep.gml:48
_hm.wait_ticks=max(0,4); _hm.pc=3; return;
break;
case 5: // IGotGunz/Assault Flak Cannon.wep.gml:35
{
if (instance_exists(id)) {
{
scrHMWeaponPost(6, (- 8), 8);
;
scrHMSoundPlay(sndFlakCannon);
;
{ var __hm_with2 = scrHMInstances(instance_create(x, y, FlakBullet)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range(6, (- 6)) * __hm_other5.accuracy));
;
speed = (12) * timescale;
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
}
}
if(__hm_break4) break;
}}
}
}
}
_hm.pc=4;
break;
case 1: // IGotGunz/Assault Flak Cannon.wep.gml:33
_hm.pc=(_hm.vars.__hm_repeat1>0)?5:0;
break;
case 6: // IGotGunz/Assault Flak Cannon.wep.gml:33
_hm.vars.__hm_repeat1=round(3); _hm.pc=1;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Auto Cracker.wep.gml::__load
function hm_IGotGunz_Auto_Cracker_wep_gml___load() {

}

// IGotGunz/Auto Cracker.wep.gml::init
function hm_IGotGunz_Auto_Cracker_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/auto cracker"].sprite = scrHMIGotGunzSpriteWeapon121("Auto Cracker.png", 2, 5);
;
global.hm_module_vars[$ "weapon:igotgunz/auto cracker"].sprbullet = scrHMIGotGunzSprite121("CrackerBullet.png", 2, 8, 8);
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_name
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_name() {
return "AUTO CRACKER";
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_sprt
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/auto cracker"].sprite;
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_type
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_auto
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_load
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_load() {
return 6;
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_cost
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_cost() {
return 3;
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_swap
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_area
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_area() {
return 6;
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_text
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_text() {
return "PARTY TIME";
;
}

// IGotGunz/Auto Cracker.wep.gml::weapon_fire
function hm_IGotGunz_Auto_Cracker_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 6);
;
scrHMSoundPitchVolume(sndFlakCannon, 1.7, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (10) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 12), 12) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/auto cracker"].sprbullet;
;
mask_index = mskFlakBullet;
;
damage = 6;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_hit = scrHMScriptRef(hm_IGotGunz_Auto_Cracker_wep_gml_crackhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Auto_Cracker_wep_gml_crackwall);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Auto_Cracker_wep_gml_crackdraw);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Auto_Cracker_wep_gml_crackdest);
;
on_step = scrHMScriptRef(hm_IGotGunz_Auto_Cracker_wep_gml_crackstep);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Auto Cracker.wep.gml::crackdraw
function hm_IGotGunz_Auto_Cracker_wep_gml_crackdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Auto Cracker.wep.gml::crackstep
function hm_IGotGunz_Auto_Cracker_wep_gml_crackstep() {
if ((irandom(3) == 1)) {
instance_create(x, y, Smoke);
}
}

// IGotGunz/Auto Cracker.wep.gml::crackhit
function hm_IGotGunz_Auto_Cracker_wep_gml_crackhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Auto Cracker.wep.gml::crackwall
function hm_IGotGunz_Auto_Cracker_wep_gml_crackwall() {
instance_destroy();
;
}

// IGotGunz/Auto Cracker.wep.gml::crackdest
function hm_IGotGunz_Auto_Cracker_wep_gml_crackdest() {
scrHMSoundPitchVolume(sndFlakExplode, 2, 1);
;
for (i = 0; (i <= 240); i += 80) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.direction + __hm_other4.i) + random_range((- 30), 30));
;
image_angle = direction;
;
speed = (12) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Axe.wep.gml::__load
function hm_IGotGunz_Axe_wep_gml___load() {

}

// IGotGunz/Axe.wep.gml::init
function hm_IGotGunz_Axe_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/axe"].sprite = scrHMIGotGunzSpriteWeapon121("Axe.png", 5, 9);
;
}

// IGotGunz/Axe.wep.gml::weapon_name
function hm_IGotGunz_Axe_wep_gml_weapon_name() {
return "AXE";
;
}

// IGotGunz/Axe.wep.gml::weapon_sprt
function hm_IGotGunz_Axe_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/axe"].sprite;
;
}

// IGotGunz/Axe.wep.gml::weapon_type
function hm_IGotGunz_Axe_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Axe.wep.gml::weapon_auto
function hm_IGotGunz_Axe_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Axe.wep.gml::weapon_melee
function hm_IGotGunz_Axe_wep_gml_weapon_melee() {
return true;
;
}

// IGotGunz/Axe.wep.gml::weapon_load
function hm_IGotGunz_Axe_wep_gml_weapon_load() {
return 46;
;
}

// IGotGunz/Axe.wep.gml::weapon_cost
function hm_IGotGunz_Axe_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Axe.wep.gml::weapon_swap
function hm_IGotGunz_Axe_wep_gml_weapon_swap() {
return sndSwapHammer;
;
}

// IGotGunz/Axe.wep.gml::weapon_area
function hm_IGotGunz_Axe_wep_gml_weapon_area() {
return 7;
;
}

// IGotGunz/Axe.wep.gml::weapon_gold
function hm_IGotGunz_Axe_wep_gml_weapon_gold() {
return 0;
;
}

// IGotGunz/Axe.wep.gml::weapon_text
function hm_IGotGunz_Axe_wep_gml_weapon_text() {
return "BIG SWING";
;
}

// IGotGunz/Axe.wep.gml::weapon_fire
function hm_IGotGunz_Axe_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndBlackSword, 0.6, 1);
;
scrHMWeaponPost(0, 4, 12);
;
for (i = (- 90); (i <= 90); i += 45) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), (y + lengthdir_y((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), Slash)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
speed = ((2 * (scrHMGetSkill(13) + 2))) * timescale;
;
sprite_index = sprHeavySlash;
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 21;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}
wepangle = (- wepangle);
;
scrHMMotionAdd(gunangle, 3.5);
;
}

// IGotGunz/Beam Gun.wep.gml::__load
function hm_IGotGunz_Beam_Gun_wep_gml___load() {

}

// IGotGunz/Beam Gun.wep.gml::init
function hm_IGotGunz_Beam_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/beam gun"].sprite = scrHMIGotGunzSpriteWeapon121("BeamGun.png", 4, 4);
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_name
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_name() {
return "BEAM GUN";
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/beam gun"].sprite;
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_type
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_auto
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_load
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_load() {
return 1;
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_cost
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_swap
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_area
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_area() {
return 11;
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_text
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_text() {
return "EAT AMMO";
;
}

// IGotGunz/Beam Gun.wep.gml::weapon_fire
function hm_IGotGunz_Beam_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(8, (- 8), 0);
;
if ((! instance_exists(Laser))) {
scrHMSoundPlay(sndLaser);
}
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(16, gunangle)), (y + lengthdir_y(16, gunangle)), Laser)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
alarm[0] = 1;
;
var __hm_other4=scrHMOther(other);
image_angle = __hm_other4.gunangle;
;
image_yscale = (1.6 + (scrHMGetSkill(17) * 0.6));
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Blade Gun.wep.gml::__load
function hm_IGotGunz_Blade_Gun_wep_gml___load() {

}

// IGotGunz/Blade Gun.wep.gml::init
function hm_IGotGunz_Blade_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/blade gun"].sprite = scrHMIGotGunzSpriteWeapon121("BladeGun.png", 3, 10);
;
global.hm_module_vars[$ "weapon:igotgunz/blade gun"].sprslash = scrHMIGotGunzSprite121("BladeGunSlash.png", 4, 24, 24);
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_name
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_name() {
return "BLADE GUN";
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_laser_sight
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_laser_sight() {
return false;
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/blade gun"].sprite;
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_type
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_type() {
return 3;
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_melee
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_auto
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_load
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_load() {
return 12;
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_cost
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_swap
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_swap() {
return sndSwapMotorized;
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_area
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_area() {
return 14;
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_text
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_text() {
return "VERY CUTTING EDGE";
;
}

// IGotGunz/Blade Gun.wep.gml::weapon_fire
function hm_IGotGunz_Blade_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 6);
;
scrHMSoundPlay(sndCrossbow);
;
scrHMSoundPlay(sndWrench);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Slash)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (18) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 6), 6) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 8;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/blade gun"].sprslash;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Blaster Machinegun.wep.gml::__load
function hm_IGotGunz_Blaster_Machinegun_wep_gml___load() {

}

// IGotGunz/Blaster Machinegun.wep.gml::init
function hm_IGotGunz_Blaster_Machinegun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/blaster machinegun"].sprite = scrHMIGotGunzSpriteWeapon121("BlasterMachinegun.png", 3, 2);
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_name
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_name() {
return "BLASTER MACHINEGUN";
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_sprt
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/blaster machinegun"].sprite;
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_type
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_auto
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_load
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_load() {
return 6;
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_cost
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_swap
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_area
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_area() {
return 7;
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_text
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_text() {
return "PEWPEWPEWPEW";
;
}

// IGotGunz/Blaster Machinegun.wep.gml::weapon_fire
function hm_IGotGunz_Blaster_Machinegun_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 6);
if (scrHMGetSkill(17)) {
scrHMSoundPlay(sndLaserUpg);
} else {
scrHMSoundPlay(sndLaser);
}
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, UltraBullet)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
creator = __hm_other4;
;
speed = (12) * timescale;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 5), 5) * __hm_other5.accuracy));
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
damage = 15;
;
typ = 1;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
image_yscale *= 0.75;
;
if (scrHMGetSkill(17)) {
{
image_xscale *= 1.4;
;
image_yscale *= 1.4;
;
damage = 20;
;
}
}
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Blaster Rifle.wep.gml::__load
function hm_IGotGunz_Blaster_Rifle_wep_gml___load() {

}

// IGotGunz/Blaster Rifle.wep.gml::init
function hm_IGotGunz_Blaster_Rifle_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/blaster rifle"].sprite = scrHMIGotGunzSpriteWeapon121("BlasterRifle.png", 4, 2);
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_name
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_name() {
return "BLASTER RIFLE";
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_sprt
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/blaster rifle"].sprite;
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_type
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_auto
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_load
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_load() {
return 12;
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_cost
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_cost() {
return 3;
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_swap
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_area
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_area() {
return 8;
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_text
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_text() {
return "PEW PEW PEW";
;
}

// IGotGunz/Blaster Rifle.wep.gml::weapon_fire
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 7, []);
}
function hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Blaster_Rifle_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Blaster Rifle.wep.gml:33
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Blaster Rifle.wep.gml:58
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Blaster Rifle.wep.gml:58
_hm.wait_ticks=max(0,2); _hm.pc=3; return;
break;
case 5: // IGotGunz/Blaster Rifle.wep.gml:37
{
scrHMWeaponPost(4, (- 4), 6);
if (scrHMGetSkill(17)) {
scrHMSoundPlay(sndLaserUpg);
} else {
scrHMSoundPlay(sndLaser);
}
;
{ var __hm_with2 = scrHMInstances(instance_create(x, y, UltraBullet)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
speed = (12) * timescale;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 2), 2) * __hm_other5.accuracy));
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
damage = 15;
;
typ = 1;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
var __hm_other8=scrHMOther(other);
creator = __hm_other8;
;
image_yscale *= 0.75;
;
if (scrHMGetSkill(17)) {
{
image_xscale *= 1.4;
;
image_yscale *= 1.4;
;
damage = 20;
;
}
}
}
}
if(__hm_break4) break;
}}
}
_hm.pc=4;
break;
case 6: // IGotGunz/Blaster Rifle.wep.gml:35
_hm.pc = (instance_exists(_hm.scope)) ? 5 : 2;
break;
case 1: // IGotGunz/Blaster Rifle.wep.gml:33
_hm.pc=(_hm.vars.__hm_repeat1>0)?6:0;
break;
case 7: // IGotGunz/Blaster Rifle.wep.gml:33
_hm.vars.__hm_repeat1=round(3); _hm.pc=1;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Blaster Shotgun.wep.gml::__load
function hm_IGotGunz_Blaster_Shotgun_wep_gml___load() {

}

// IGotGunz/Blaster Shotgun.wep.gml::init
function hm_IGotGunz_Blaster_Shotgun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/blaster shotgun"].sprite = scrHMIGotGunzSpriteWeapon121("BlasterShotgun.png", 2, 2);
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_name
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_name() {
return "BLASTER SHOTGUN";
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_sprt
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/blaster shotgun"].sprite;
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_type
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_auto
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_load
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_load() {
return 26;
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_cost
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_cost() {
return 5;
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_swap
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_area
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_area() {
return 12;
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_text
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_text() {
return "MULTI PEW";
;
}

// IGotGunz/Blaster Shotgun.wep.gml::weapon_fire
function hm_IGotGunz_Blaster_Shotgun_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 8), 8);
;
if (scrHMGetSkill(17)) {
scrHMSoundPlay(sndLaserUpg);
} else {
scrHMSoundPlay(sndLaser);
}
;
for (i = (- 20); (i < 30); i += 10) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, UltraBullet)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (12) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 15;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
image_yscale *= 0.75;
;
if (scrHMGetSkill(17)) {
{
image_xscale *= 1.4;
;
image_yscale *= 1.4;
;
damage = 20;
;
}
}
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Blaster.wep.gml::__load
function hm_IGotGunz_Blaster_wep_gml___load() {

}

// IGotGunz/Blaster.wep.gml::init
function hm_IGotGunz_Blaster_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/blaster"].sprite = scrHMIGotGunzSpriteWeapon121("Blaster.png", 0, 2);
;
}

// IGotGunz/Blaster.wep.gml::weapon_name
function hm_IGotGunz_Blaster_wep_gml_weapon_name() {
return "BLASTER";
;
}

// IGotGunz/Blaster.wep.gml::weapon_sprt
function hm_IGotGunz_Blaster_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/blaster"].sprite;
;
}

// IGotGunz/Blaster.wep.gml::weapon_type
function hm_IGotGunz_Blaster_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Blaster.wep.gml::weapon_auto
function hm_IGotGunz_Blaster_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Blaster.wep.gml::weapon_load
function hm_IGotGunz_Blaster_wep_gml_weapon_load() {
return 12;
;
}

// IGotGunz/Blaster.wep.gml::weapon_cost
function hm_IGotGunz_Blaster_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Blaster.wep.gml::weapon_swap
function hm_IGotGunz_Blaster_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Blaster.wep.gml::weapon_area
function hm_IGotGunz_Blaster_wep_gml_weapon_area() {
return 4;
;
}

// IGotGunz/Blaster.wep.gml::weapon_text
function hm_IGotGunz_Blaster_wep_gml_weapon_text() {
return "PEW PEW";
;
}

// IGotGunz/Blaster.wep.gml::weapon_fire
function hm_IGotGunz_Blaster_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 6);
if (scrHMGetSkill(17)) {
scrHMSoundPlay(sndLaserUpg);
} else {
scrHMSoundPlay(sndLaser);
}
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, UltraBullet)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (12) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 15;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
image_yscale *= 0.75;
;
if (scrHMGetSkill(17)) {
{
image_xscale *= 1.4;
;
image_yscale *= 1.4;
;
damage = 20;
;
}
}
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Blood Spewer.wep.gml::__load
function hm_IGotGunz_Blood_Spewer_wep_gml___load() {

}

// IGotGunz/Blood Spewer.wep.gml::init
function hm_IGotGunz_Blood_Spewer_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/blood spewer"].sprite = scrHMIGotGunzSpriteWeapon121("BloodSpewer.png", 6, 6);
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_name
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_name() {
return "BLOOD SPEWER";
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_sprt
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/blood spewer"].sprite;
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_type
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_type() {
return 4;
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_auto
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_load
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_load() {
return 36;
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_cost
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_swap
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_swap() {
return sndSwapExplosive;
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_area
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_area() {
return 12;
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_text
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_text() {
return "BATHE IN BLOOD";
;
}

// IGotGunz/Blood Spewer.wep.gml::weapon_fire
function hm_IGotGunz_Blood_Spewer_wep_gml_weapon_fire(_hml__hm_weapon) {
if ((ammo[scrHMWeaponType(_hml__hm_weapon)] < 5)) {
{
scrHMSoundPlay(sndBloodHurt);
;
scrHMIGotGunzProjectileHit121(id, 2, 0, 0);
;
lasthit = [scrHMWeaponSprite(_hml__hm_weapon), scrHMWeaponName(_hml__hm_weapon)];
;
ammo[4] += 5;
;
}
}
if ((infammo == 0)) {
ammo[scrHMWeaponType(_hml__hm_weapon)] -= 5;
}
scrHMWeaponPost(4, (- 4), 6);
scrHMSoundPlay(sndBloodCannon);
;
for (i = (- 20); (i < 30); i += 10) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, BloodGrenade)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (random_range(6, 12)) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
{ var __hm_with7 = scrHMInstances(instance_create((x + lengthdir_x(16, ((scrHMOther(other)).i * (scrHMOther(other)).accuracy))), (y + lengthdir_y(16, ((scrHMOther(other)).i * (scrHMOther(other)).accuracy))), MeatExplosion)), __hm_break9=false;
for (var __hm_index8=0; __hm_index8<array_length(__hm_with7); ++__hm_index8) {
if(instance_exists(__hm_with7[__hm_index8])) with (__hm_with7[__hm_index8]) {
{
var __hm_other10=scrHMOther(other);
team = __hm_other10.team;
;
}
}
if(__hm_break9) break;
}}
}
}

// IGotGunz/Bomb Launcher.wep.gml::__load
function hm_IGotGunz_Bomb_Launcher_wep_gml___load() {

}

// IGotGunz/Bomb Launcher.wep.gml::init
function hm_IGotGunz_Bomb_Launcher_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/bomb launcher"].sprite = scrHMIGotGunzSpriteWeapon121("BombLauncher.png", 2, 4);
;
global.hm_module_vars[$ "weapon:igotgunz/bomb launcher"].sprnade = scrHMIGotGunzSprite121("Bomb.png", 1, 6, 6);
;
global.hm_module_vars[$ "weapon:igotgunz/bomb launcher"].sprblink = scrHMIGotGunzSprite121("BombBlink.png", 2, 6, 6);
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_name
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_name() {
return "BOMB LAUNCHER";
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_sprt
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/bomb launcher"].sprite;
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_type
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_type() {
return 4;
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_melee
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_auto
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_load
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_load() {
return 12;
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_cost
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_swap
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_swap() {
return sndSwapExplosive;
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_area
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_area() {
return 2;
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_text
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_text() {
return "SOMEONE SET UP US THE BOMB";
;
}

// IGotGunz/Bomb Launcher.wep.gml::weapon_fire
function hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 5), 8);
;
scrHMSoundPitchVolume(sndGrenade, 0.6, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 4), 4) * __hm_other4.accuracy));
;
var __hm_other5=scrHMOther(other);
speed = (((point_distance(x, y, mouse_x[__hm_other5.index], mouse_y[__hm_other5.index]) / 12) + 4)) * timescale;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
damage = 3;
;
typ = 1;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/bomb launcher"].sprnade;
;
on_step = scrHMScriptRef(hm_IGotGunz_Bomb_Launcher_wep_gml_bombstep);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Bomb_Launcher_wep_gml_bombhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Bomb_Launcher_wep_gml_bombwall);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Bomb_Launcher_wep_gml_bombdestroy);
;
bombtimer = 60;
;
friction = (0.5) * (timescale * timescale);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Bomb Launcher.wep.gml::bombstep
function hm_IGotGunz_Bomb_Launcher_wep_gml_bombstep() {
image_angle += ((speed / timescale) * 2);
;
bombtimer -= 1;
;
if ((bombtimer < 11)) {
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/bomb launcher"].sprblink;
}
if ((((bombtimer < 1) || place_meeting(x, y, Explosion)) || place_meeting(x, y, SmallExplosion))) {
instance_destroy();
}
}

// IGotGunz/Bomb Launcher.wep.gml::bombhit
function hm_IGotGunz_Bomb_Launcher_wep_gml_bombhit() {
instance_destroy();
;
}

// IGotGunz/Bomb Launcher.wep.gml::bombwall
function hm_IGotGunz_Bomb_Launcher_wep_gml_bombwall() {
scrHMSoundPitchVolume(sndGrenadeHitWall, 0.6, 1);
;
instance_create(x, y, Dust);
;
move_bounce_solid(true);
;
speed -= (4) * timescale;
;
if (((speed / timescale) < 0)) {
speed = (0) * timescale;
}
}

// IGotGunz/Bomb Launcher.wep.gml::bombdestroy
function hm_IGotGunz_Bomb_Launcher_wep_gml_bombdestroy() {
scrHMSoundPlay(sndExplosion);
;
for (i = 0; (i < 360); i += 60) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(4, (direction + i))), (y + lengthdir_y(4, (direction + i))), SmallExplosion)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
hitid = [sprite_index, "SMALL EXPLOSION"];
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Bouncer Cracker.wep.gml::__load
function hm_IGotGunz_Bouncer_Cracker_wep_gml___load() {

}

// IGotGunz/Bouncer Cracker.wep.gml::init
function hm_IGotGunz_Bouncer_Cracker_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/bouncer cracker"].sprite = scrHMIGotGunzSpriteWeapon121("BouncerCracker.png", 2, 6);
;
global.hm_module_vars[$ "weapon:igotgunz/bouncer cracker"].sprbullet = scrHMIGotGunzSprite121("CrackerBulletBouncer.png", 1, 8, 8);
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_name
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_name() {
return "BOUNCER CRACKER";
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_sprt
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/bouncer cracker"].sprite;
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_type
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_auto
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_load
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_load() {
return 13;
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_cost
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_cost() {
return 4;
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_swap
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_area
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_area() {
return 7;
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_text
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_text() {
return "SPLIT SHOT";
;
}

// IGotGunz/Bouncer Cracker.wep.gml::weapon_fire
function hm_IGotGunz_Bouncer_Cracker_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 6);
;
scrHMSoundPitchVolume(sndFlakCannon, 2, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (7) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/bouncer cracker"].sprbullet;
;
mask_index = mskFlakBullet;
;
damage = 6;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_hit = scrHMScriptRef(hm_IGotGunz_Bouncer_Cracker_wep_gml_crackhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Bouncer_Cracker_wep_gml_crackwall);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Bouncer_Cracker_wep_gml_crackdraw);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Bouncer_Cracker_wep_gml_crackdest);
;
on_step = scrHMScriptRef(hm_IGotGunz_Bouncer_Cracker_wep_gml_crackstep);
;
rspeed = 10;
;
bounced = 0;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Bouncer Cracker.wep.gml::crackdraw
function hm_IGotGunz_Bouncer_Cracker_wep_gml_crackdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Bouncer Cracker.wep.gml::crackstep
function hm_IGotGunz_Bouncer_Cracker_wep_gml_crackstep() {
if ((irandom(7) == 1)) {
instance_create(x, y, Smoke);
}
image_angle += rspeed;
;
}

// IGotGunz/Bouncer Cracker.wep.gml::crackhit
function hm_IGotGunz_Bouncer_Cracker_wep_gml_crackhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Bouncer Cracker.wep.gml::crackwall
function hm_IGotGunz_Bouncer_Cracker_wep_gml_crackwall() {
if ((bounced < 1)) {
{
bounced += 1;
;
move_bounce_solid(false);
;
}
}
if ((bounced == 1)) {
{
instance_destroy();
;
}
}
}

// IGotGunz/Bouncer Cracker.wep.gml::crackdest
function hm_IGotGunz_Bouncer_Cracker_wep_gml_crackdest() {
scrHMSoundPitchVolume(sndFlakExplode, 2, 1);
;
for (i = 0; (i <= 240); i += 80) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, BouncerBullet)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.direction + __hm_other4.i) + random_range((- 30), 30));
;
image_angle = direction;
;
speed = (6) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Breaker.wep.gml::__load
function hm_IGotGunz_Breaker_wep_gml___load() {

}

// IGotGunz/Breaker.wep.gml::init
function hm_IGotGunz_Breaker_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/breaker"].sprite = scrHMIGotGunzSpriteWeapon121("Breaker.png", 4, 5);
;
global.hm_module_vars[$ "weapon:igotgunz/breaker"].sprbullet = scrHMIGotGunzSprite121("BreakerShot.png", 2, 12, 12);
;
global.hm_module_vars[$ "weapon:igotgunz/breaker"].sprdigger = scrHMIGotGunzSprite121("DiggerTHX.png", 2, 8, 8);
;
}

// IGotGunz/Breaker.wep.gml::weapon_name
function hm_IGotGunz_Breaker_wep_gml_weapon_name() {
return "BREAKER";
;
}

// IGotGunz/Breaker.wep.gml::weapon_sprt
function hm_IGotGunz_Breaker_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/breaker"].sprite;
;
}

// IGotGunz/Breaker.wep.gml::weapon_type
function hm_IGotGunz_Breaker_wep_gml_weapon_type() {
return 4;
;
}

// IGotGunz/Breaker.wep.gml::weapon_auto
function hm_IGotGunz_Breaker_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Breaker.wep.gml::weapon_load
function hm_IGotGunz_Breaker_wep_gml_weapon_load() {
return 14;
;
}

// IGotGunz/Breaker.wep.gml::weapon_cost
function hm_IGotGunz_Breaker_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Breaker.wep.gml::weapon_swap
function hm_IGotGunz_Breaker_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Breaker.wep.gml::weapon_area
function hm_IGotGunz_Breaker_wep_gml_weapon_area() {
return 14;
;
}

// IGotGunz/Breaker.wep.gml::weapon_text
function hm_IGotGunz_Breaker_wep_gml_weapon_text() {
return "BREAK IT DOWN";
;
}

// IGotGunz/Breaker.wep.gml::weapon_fire
function hm_IGotGunz_Breaker_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 12);
;
scrHMSoundPitchVolume(sndFlakCannon, 1.2, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (10) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/breaker"].sprbullet;
;
mask_index = mskFlakBullet;
;
damage = 22;
;
knockback_speed = (4) * timescale;
;
rspeed = 1;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_anim = scrHMScriptRef(hm_IGotGunz_Breaker_wep_gml_breakanim);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Breaker_wep_gml_breakhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Breaker_wep_gml_breakwall);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Breaker_wep_gml_breakdest);
;
on_step = scrHMScriptRef(hm_IGotGunz_Breaker_wep_gml_breakstep);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Breaker.wep.gml::breakanim
function hm_IGotGunz_Breaker_wep_gml_breakanim() {
image_speed = (0) * timescale;
;
image_index = 1;
;
}

// IGotGunz/Breaker.wep.gml::breakstep
function hm_IGotGunz_Breaker_wep_gml_breakstep() {
if ((irandom(1) == 1)) {
instance_create(x, y, Smoke);
}
image_angle += rspeed;
;
if ((rspeed < 10)) {
rspeed += 1;
}
}

// IGotGunz/Breaker.wep.gml::breakhit
function hm_IGotGunz_Breaker_wep_gml_breakhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Breaker.wep.gml::breakwall
function hm_IGotGunz_Breaker_wep_gml_breakwall() {
{ var __hm_with1 = scrHMInstances((scrHMOther(other))), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
instance_create(x, y, FloorExplo);
;
instance_destroy();
;
}
}
if(__hm_break3) break;
}}
instance_destroy();
;
}

// IGotGunz/Breaker.wep.gml::breakdest
function hm_IGotGunz_Breaker_wep_gml_breakdest() {
scrHMSoundPlay(sndExplosion);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Explosion)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
hitid = [sprite_index, "EXPLOSION"];
;
}
}
if(__hm_break3) break;
}}
scrHMSoundPitchVolume(sndFlakExplode, 0.8, 1);
;
for (i = 0; (i <= 240); i += 40) {
{ var __hm_with4 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break6=false;
for (var __hm_index5=0; __hm_index5<array_length(__hm_with4); ++__hm_index5) {
if(instance_exists(__hm_with4[__hm_index5])) with (__hm_with4[__hm_index5]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/breaker"].sprdigger;
;
mask_index = mskBullet1;
;
var __hm_other7=scrHMOther(other);
direction = ((__hm_other7.direction + __hm_other7.i) + random_range((- 10), 10));
;
image_angle = direction;
;
damage = 5;
;
knockback_speed = (2) * timescale;
;
speed = (12) * timescale;
;
typ = 1;
;
var __hm_other8=scrHMOther(other);
creator = __hm_other8;
;
var __hm_other9=scrHMOther(other);
team = __hm_other9.team;
;
on_step = scrHMScriptRef(hm_IGotGunz_Breaker_wep_gml_dgstep);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Breaker_wep_gml_dghit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Breaker_wep_gml_dgwall);
;
on_anim = scrHMScriptRef(hm_IGotGunz_Breaker_wep_gml_dganim);
;
}
}
if(__hm_break6) break;
}}
}
}

// IGotGunz/Breaker.wep.gml::dgstep
function hm_IGotGunz_Breaker_wep_gml_dgstep() {
if ((irandom(2) == 1)) {
instance_create(x, y, Dust);
}
}

// IGotGunz/Breaker.wep.gml::dghit
function hm_IGotGunz_Breaker_wep_gml_dghit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
if (((scrHMOther(other)).hp > 0)) {
instance_destroy();
}
}

// IGotGunz/Breaker.wep.gml::dgwall
function hm_IGotGunz_Breaker_wep_gml_dgwall() {
{ var __hm_with1 = scrHMInstances((scrHMOther(other))), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
instance_create(x, y, FloorExplo);
;
instance_destroy();
;
}
}
if(__hm_break3) break;
}}
instance_destroy();
;
}

// IGotGunz/Breaker.wep.gml::dganim
function hm_IGotGunz_Breaker_wep_gml_dganim() {
image_speed = (0) * timescale;
;
image_index = 1;
;
}

// IGotGunz/Burst Pistol.wep.gml::__load
function hm_IGotGunz_Burst_Pistol_wep_gml___load() {

}

// IGotGunz/Burst Pistol.wep.gml::init
function hm_IGotGunz_Burst_Pistol_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/burst pistol"].sprite = sprRevolver;
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_name
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_name() {
return "BURST PISTOL";
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_sprt
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/burst pistol"].sprite;
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_type
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_auto
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_load
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_load() {
return 0;
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_cost
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_swap
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_swap() {
return sndSwapPistol;
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_area
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_area() {
return 13;
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_text
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_text() {
return "ALL AT ONCE";
;
}

// IGotGunz/Burst Pistol.wep.gml::weapon_fire
function hm_IGotGunz_Burst_Pistol_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 1), 1);
;
scrHMSoundPlay(sndMachinegun);
;
if ((irandom(5) == 1)) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Shell)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
scrHMMotionAdd(((__hm_other4.gunangle + (__hm_other4.right * 90)) + random_range((- 40), 40)), random_range(2, 4));
;
}
}
if(__hm_break3) break;
}}
}
{ var __hm_with5 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break7=false;
for (var __hm_index6=0; __hm_index6<array_length(__hm_with5); ++__hm_index6) {
if(instance_exists(__hm_with5[__hm_index6])) with (__hm_with5[__hm_index6]) {
{
var __hm_other8=scrHMOther(other);
direction = (__hm_other8.gunangle + (random_range((- 2), 2) * __hm_other8.accuracy));
;
image_angle = direction;
;
speed = (16) * timescale;
;
var __hm_other9=scrHMOther(other);
team = __hm_other9.team;
;
var __hm_other10=scrHMOther(other);
creator = __hm_other10;
;
}
}
if(__hm_break7) break;
}}
}

// IGotGunz/Cracker.wep.gml::__load
function hm_IGotGunz_Cracker_wep_gml___load() {

}

// IGotGunz/Cracker.wep.gml::init
function hm_IGotGunz_Cracker_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/cracker"].sprite = scrHMIGotGunzSpriteWeapon121("Cracker.png", 2, 5);
;
global.hm_module_vars[$ "weapon:igotgunz/cracker"].sprbullet = scrHMIGotGunzSprite121("CrackerBullet.png", 2, 8, 8);
;
}

// IGotGunz/Cracker.wep.gml::weapon_name
function hm_IGotGunz_Cracker_wep_gml_weapon_name() {
return "CRACKER";
;
}

// IGotGunz/Cracker.wep.gml::weapon_sprt
function hm_IGotGunz_Cracker_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/cracker"].sprite;
;
}

// IGotGunz/Cracker.wep.gml::weapon_type
function hm_IGotGunz_Cracker_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Cracker.wep.gml::weapon_auto
function hm_IGotGunz_Cracker_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Cracker.wep.gml::weapon_load
function hm_IGotGunz_Cracker_wep_gml_weapon_load() {
return 16;
;
}

// IGotGunz/Cracker.wep.gml::weapon_cost
function hm_IGotGunz_Cracker_wep_gml_weapon_cost() {
return 3;
;
}

// IGotGunz/Cracker.wep.gml::weapon_swap
function hm_IGotGunz_Cracker_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Cracker.wep.gml::weapon_area
function hm_IGotGunz_Cracker_wep_gml_weapon_area() {
return 4;
;
}

// IGotGunz/Cracker.wep.gml::weapon_text
function hm_IGotGunz_Cracker_wep_gml_weapon_text() {
return "SPLIT SHOT";
;
}

// IGotGunz/Cracker.wep.gml::weapon_fire
function hm_IGotGunz_Cracker_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 6);
;
scrHMSoundPitchVolume(sndFlakCannon, 2, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (10) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/cracker"].sprbullet;
;
mask_index = mskFlakBullet;
;
damage = 6;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_hit = scrHMScriptRef(hm_IGotGunz_Cracker_wep_gml_crackhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Cracker_wep_gml_crackwall);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Cracker_wep_gml_crackdraw);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Cracker_wep_gml_crackdest);
;
on_step = scrHMScriptRef(hm_IGotGunz_Cracker_wep_gml_crackstep);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Cracker.wep.gml::crackdraw
function hm_IGotGunz_Cracker_wep_gml_crackdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Cracker.wep.gml::crackstep
function hm_IGotGunz_Cracker_wep_gml_crackstep() {
if ((irandom(3) == 1)) {
instance_create(x, y, Smoke);
}
}

// IGotGunz/Cracker.wep.gml::crackhit
function hm_IGotGunz_Cracker_wep_gml_crackhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Cracker.wep.gml::crackwall
function hm_IGotGunz_Cracker_wep_gml_crackwall() {
instance_destroy();
;
}

// IGotGunz/Cracker.wep.gml::crackdest
function hm_IGotGunz_Cracker_wep_gml_crackdest() {
scrHMSoundPitchVolume(sndFlakExplode, 2, 1);
;
for (i = 0; (i <= 240); i += 80) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.direction + __hm_other4.i) + random_range((- 30), 30));
;
image_angle = direction;
;
speed = (12) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Deleter.wep.gml::__load
function hm_IGotGunz_Deleter_wep_gml___load() {

}

// IGotGunz/Deleter.wep.gml::init
function hm_IGotGunz_Deleter_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/deleter"].sprite = scrHMIGotGunzSpriteWeapon121("Deleter.png", 2, 4);
;
}

// IGotGunz/Deleter.wep.gml::weapon_name
function hm_IGotGunz_Deleter_wep_gml_weapon_name() {
return "DELETER";
;
}

// IGotGunz/Deleter.wep.gml::weapon_sprt
function hm_IGotGunz_Deleter_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/deleter"].sprite;
;
}

// IGotGunz/Deleter.wep.gml::weapon_type
function hm_IGotGunz_Deleter_wep_gml_weapon_type() {
return 2;
;
}

// IGotGunz/Deleter.wep.gml::weapon_auto
function hm_IGotGunz_Deleter_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Deleter.wep.gml::weapon_load
function hm_IGotGunz_Deleter_wep_gml_weapon_load() {
return 56;
;
}

// IGotGunz/Deleter.wep.gml::weapon_cost
function hm_IGotGunz_Deleter_wep_gml_weapon_cost() {
return 5;
;
}

// IGotGunz/Deleter.wep.gml::weapon_swap
function hm_IGotGunz_Deleter_wep_gml_weapon_swap() {
return sndSwapShotgun;
;
}

// IGotGunz/Deleter.wep.gml::weapon_area
function hm_IGotGunz_Deleter_wep_gml_weapon_area() {
return 14;
;
}

// IGotGunz/Deleter.wep.gml::weapon_text
function hm_IGotGunz_Deleter_wep_gml_weapon_text() {
return "DELET THIS";
;
}

// IGotGunz/Deleter.wep.gml::weapon_fire
function hm_IGotGunz_Deleter_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 12);
;
scrHMSoundPitchVolume(sndEraser, 0.7, 1);
;
deldir = (random_range((- 6), 6) * accuracy);
;
for (i = 0; (i < 7); i += 1) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Slug)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.gunangle + __hm_other4.deldir) + random_range((- 2), 2));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
speed = ((__hm_other5.i + 12)) * timescale;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
}
}
if(__hm_break3) break;
}}
}
scrHMMotionAdd(gunangle, (- 4));
;
}

// IGotGunz/Delta Bazooka.wep.gml::__load
function hm_IGotGunz_Delta_Bazooka_wep_gml___load() {

}

// IGotGunz/Delta Bazooka.wep.gml::init
function hm_IGotGunz_Delta_Bazooka_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprite = scrHMIGotGunzSpriteWeapon121("DeltaBazooka.png", 8, 3);
;
global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprrocket = scrHMIGotGunzSprite121("DeltaRocket.png", 1, 4, 4);
;
global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprflame = scrHMIGotGunzSprite121("DeltaRocketFlame.png", 3, 18, 6);
;
global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprexplo = scrHMIGotGunzSprite121("DeltaExplosion.png", 9, 24, 24);
;
global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprsmallexplo = scrHMIGotGunzSprite121("SmallDeltaExplosion.png", 7, 12, 12);
;
global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprsmoke = scrHMIGotGunzSprite121("DeltaSmoke.png", 5, 12, 12);
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_name
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_name() {
return "DELTA BAZOOKA";
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_sprt
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprite;
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_type
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_melee
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_auto
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_load
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_load() {
return 24;
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_cost
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_swap
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_swap() {
return sndSwapExplosive;
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_area
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_area() {
return 24;
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_text
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_text() {
return "UNLIMITED ROCKETS";
;
}

// IGotGunz/Delta Bazooka.wep.gml::weapon_fire
function hm_IGotGunz_Delta_Bazooka_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 5), 8);
;
scrHMSoundPitchVolume(sndRocket, 1.6, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(8, gunangle)), (y + lengthdir_y(8, gunangle)), CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 2), 2) * __hm_other5.accuracy));
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprrocket;
;
image_angle = direction;
;
damage = 20;
;
typ = 2;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
alarm[1] = 5;
;
speed = (2) * timescale;
;
active = 0;
;
on_step = hm_IGotGunz_Delta_Bazooka_wep_gml_drcktstep;
;
on_draw = hm_IGotGunz_Delta_Bazooka_wep_gml_drcktdraw;
;
on_destroy = hm_IGotGunz_Delta_Bazooka_wep_gml_drcktdestroy;
;
scrHMSoundPitchVolume(sndRocketFly, 1.5, 1);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Delta Bazooka.wep.gml::drcktstep
function hm_IGotGunz_Delta_Bazooka_wep_gml_drcktstep() {
if ((alarm[1] >= 0)) {
{
alarm[1] -= 1;
;
if ((alarm[1] == 0)) {
{
active = 1;
;
scrHMIGotGunzShake121(x, y, 4);
;
}
}
}
}
if (active) {
{
if ((irandom(1) == 1)) {
{ var __hm_with1 = scrHMInstances(instance_create((x - lengthdir_x(((speed / timescale) * 2), image_angle)), (y - lengthdir_y(((speed / timescale) * 2), image_angle)), Smoke)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprsmoke;
;
}
}
if(__hm_break3) break;
}}
}
if (((speed / timescale) < 12)) {
speed += (0.5) * timescale;
} else {
speed = (10) * timescale;
}
;
}
}
}

// IGotGunz/Delta Bazooka.wep.gml::drcktdraw
function hm_IGotGunz_Delta_Bazooka_wep_gml_drcktdraw() {
if (active) {
{
scrHMDrawSpriteExt(global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprflame, (- 1), (x - lengthdir_x(4, image_angle)), (y - lengthdir_y(4, image_angle)), 1, 1.2, image_angle, c_white, image_alpha);
;
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprflame, 0, x, y, (2 * image_xscale), (2 * image_yscale), image_angle, c_white, 0.1);
;
}
}
gpu_set_blendmode(bm_normal);
;
draw_self();
;
}

// IGotGunz/Delta Bazooka.wep.gml::drcktdestroy
function hm_IGotGunz_Delta_Bazooka_wep_gml_drcktdestroy() {
scrHMSoundPitchVolume(sndExplosionL, 1.4, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Explosion)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprexplo;
;
hitid = [sprite_index, "DELTA EXPLOSION"];
;
}
}
if(__hm_break3) break;
}}
for (i = 2; (i <= 6); i += 1) {
{ var __hm_with4 = scrHMInstances(instance_create((x + lengthdir_x((16 * i), direction)), (y + lengthdir_y((16 * i), direction)), SmallExplosion)), __hm_break6=false;
for (var __hm_index5=0; __hm_index5<array_length(__hm_with4); ++__hm_index5) {
if(instance_exists(__hm_with4[__hm_index5])) with (__hm_with4[__hm_index5]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta bazooka"].sprsmallexplo;
;
hitid = [sprite_index, "SMALL DELTA EXPLOSION"];
;
}
}
if(__hm_break6) break;
}}
}
}

// IGotGunz/Delta Plasma Gun.wep.gml::__load
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml___load() {

}

// IGotGunz/Delta Plasma Gun.wep.gml::init
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/delta plasma gun"].sprite = scrHMIGotGunzSpriteWeapon121("DeltaPlasmaGun.png", 1, 4);
;
global.hm_module_vars[$ "weapon:igotgunz/delta plasma gun"].sprplasma = scrHMIGotGunzSprite121("DeltaPlasma.png", 2, 12, 12);
;
global.hm_module_vars[$ "weapon:igotgunz/delta plasma gun"].sprplasmaexplo = scrHMIGotGunzSprite121("DeltaPlasmaImpact.png", 7, 16, 16);
;
global.hm_module_vars[$ "weapon:igotgunz/delta plasma gun"].sprtrail = scrHMIGotGunzSprite121("DeltaPlasmaTrail.png", 3, 4, 4);
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_name
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_name() {
return "DELTA PLASMA GUN";
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/delta plasma gun"].sprite;
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_type
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_auto
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_load
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_load() {
return 26;
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_cost
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_melee
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_melee() {
return false;
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_swap
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_area
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_area() {
return 24;
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_text
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_text() {
return "UNLIMITED PLASMA";
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::weapon_fire
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 5), 5);
;
scrHMSoundPlay(sndPlasmaRifle);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta plasma gun"].sprplasma;
;
mask_index = mskPlasma;
;
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
damage = 5;
;
knockback_speed = (6) * timescale;
;
image_xscale = (1.6 + (scrHMGetSkill(17) * 0.6));
;
image_yscale = image_xscale;
;
image_index = 1;
;
image_speed = (0) * timescale;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 3), 3) * __hm_other5.accuracy));
;
speed = (4) * timescale;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
image_angle = direction;
;
on_hit = scrHMScriptRef(hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplshit);
;
on_step = scrHMScriptRef(hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplsstep);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplswall);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplsdraw);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplsdestroy);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Delta Plasma Gun.wep.gml::dplsstep
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplsstep() {
{ var __hm_with1 = scrHMInstances(instance_create((x + random_range((- 4), 4)), (y + random_range((- 4), 4)), PlasmaTrail)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta plasma gun"].sprtrail;
;
}
}
if(__hm_break3) break;
}}
if (((speed / timescale) < 8)) {
speed += (0.05) * timescale;
}
if ((image_xscale < 0.5)) {
instance_destroy();
}
}

// IGotGunz/Delta Plasma Gun.wep.gml::dplshit
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplshit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
image_xscale -= 0.1;
;
image_yscale -= 0.1;
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::dplswall
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplswall() {
instance_destroy();
;
}

// IGotGunz/Delta Plasma Gun.wep.gml::dplsdestroy
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplsdestroy() {
scrHMSoundPlay(sndPlasmaHit);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, PlasmaImpact)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta plasma gun"].sprplasmaexplo;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Delta Plasma Gun.wep.gml::dplsdraw
function hm_IGotGunz_Delta_Plasma_Gun_wep_gml_dplsdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
;
}

// IGotGunz/Delta Rifle.wep.gml::__load
function hm_IGotGunz_Delta_Rifle_wep_gml___load() {

}

// IGotGunz/Delta Rifle.wep.gml::init
function hm_IGotGunz_Delta_Rifle_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/delta rifle"].sprite = scrHMIGotGunzSpriteWeapon121("DeltaRifle.png", 3, 5);
;
global.hm_module_vars[$ "weapon:igotgunz/delta rifle"].sprbullet = scrHMIGotGunzSprite121("DeltaBullet.png", 2, 4, 8);
;
global.hm_module_vars[$ "weapon:igotgunz/delta rifle"].sprbullethit = scrHMIGotGunzSprite121("DeltaBulletHit.png", 4, 0, 8);
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_name
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_name() {
return "DELTA RIFLE";
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_sprt
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/delta rifle"].sprite;
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_type
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_auto
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_load
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_load() {
return 7;
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_cost
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_melee
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_melee() {
return false;
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_swap
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_area
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_area() {
return 24;
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_text
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_text() {
return "UNLIMITED BULLETS";
;
}

// IGotGunz/Delta Rifle.wep.gml::weapon_fire
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Delta_Rifle_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 7, []);
}
function hm_IGotGunz_Delta_Rifle_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Delta_Rifle_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Delta Rifle.wep.gml:38
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Delta Rifle.wep.gml:62
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Delta Rifle.wep.gml:62
_hm.wait_ticks=max(0,2); _hm.pc=3; return;
break;
case 5: // IGotGunz/Delta Rifle.wep.gml:42
{
scrHMWeaponPost(4, (- 5), 5);
;
scrHMSoundPlay(sndPistol);
;
{ var __hm_with2 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (4 * __hm_other5.accuracy));
;
speed = (16) * timescale;
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta rifle"].sprbullet;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
}
}
if(__hm_break4) break;
}}
{ var __hm_with8 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break10=false;
for (var __hm_index9=0; __hm_index9<array_length(__hm_with8); ++__hm_index9) {
if(instance_exists(__hm_with8[__hm_index9])) with (__hm_with8[__hm_index9]) {
{
var __hm_other11=scrHMOther(other);
direction = (__hm_other11.gunangle - (4 * __hm_other11.accuracy));
;
speed = (16) * timescale;
;
image_angle = direction;
;
var __hm_other12=scrHMOther(other);
team = __hm_other12.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta rifle"].sprbullet;
;
var __hm_other13=scrHMOther(other);
creator = __hm_other13;
;
}
}
if(__hm_break10) break;
}}
}
_hm.pc=4;
break;
case 6: // IGotGunz/Delta Rifle.wep.gml:40
_hm.pc = (instance_exists(_hm.scope)) ? 5 : 2;
break;
case 1: // IGotGunz/Delta Rifle.wep.gml:38
_hm.pc=(_hm.vars.__hm_repeat1>0)?6:0;
break;
case 7: // IGotGunz/Delta Rifle.wep.gml:38
_hm.vars.__hm_repeat1=round(2); _hm.pc=1;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Delta Slugger.wep.gml::__load
function hm_IGotGunz_Delta_Slugger_wep_gml___load() {

}

// IGotGunz/Delta Slugger.wep.gml::init
function hm_IGotGunz_Delta_Slugger_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprite = scrHMIGotGunzSpriteWeapon121("DeltaSlugger.png", 0, 3);
;
global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprslug = scrHMIGotGunzSprite121("DeltaSlug.png", 2, 12, 12);
;
global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprslugvanish = scrHMIGotGunzSprite121("DeltaSlugDisappear.png", 6, 12, 12);
;
global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprslughit = scrHMIGotGunzSprite121("DeltaSlugHit.png", 4, 12, 12);
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_name
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_name() {
return "DELTA SLUGGER";
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_sprt
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprite;
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_type
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_auto
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_load
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_load() {
return 12;
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_cost
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_melee
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_melee() {
return false;
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_swap
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_swap() {
return sndSwapShotgun;
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_area
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_area() {
return 24;
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_text
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_text() {
return "UNLIMITED SLUGS";
;
}

// IGotGunz/Delta Slugger.wep.gml::weapon_fire
function hm_IGotGunz_Delta_Slugger_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 5), 5);
;
scrHMSoundPlay(sndSlugger);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprslug;
;
speed = ((16 + random(2))) * timescale;
;
friction = (1) * (timescale * timescale);
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 2), 2) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 34;
;
knockback_speed = (5) * timescale;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_step = scrHMScriptRef(hm_IGotGunz_Delta_Slugger_wep_gml_dslugstep);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Delta_Slugger_wep_gml_dslugwall);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Delta_Slugger_wep_gml_dslugdestroy);
;
image_speed = (0.4) * timescale;
;
on_anim = scrHMScriptRef(hm_IGotGunz_Delta_Slugger_wep_gml_dsluganim);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Delta_Slugger_wep_gml_dslugdraw);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Delta Slugger.wep.gml::dslugstep
function hm_IGotGunz_Delta_Slugger_wep_gml_dslugstep() {
if (((speed / timescale) <= 0.7)) {
{
image_speed = (0.4) * timescale;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprslugvanish;
;
}
}
}

// IGotGunz/Delta Slugger.wep.gml::dsluganim
function hm_IGotGunz_Delta_Slugger_wep_gml_dsluganim() {
if ((sprite_index == global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprslug)) {
{
image_index = 1;
;
image_speed = (0) * timescale;
;
damage -= 8;
;
}
}
if ((sprite_index == global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprslugvanish)) {
{
scrHMDelete(id);
;
}
}
}

// IGotGunz/Delta Slugger.wep.gml::dslugdestroy
function hm_IGotGunz_Delta_Slugger_wep_gml_dslugdestroy() {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, BulletHit)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta slugger"].sprslughit;
;
image_speed = (0.4) * timescale;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Delta Slugger.wep.gml::dslugwall
function hm_IGotGunz_Delta_Slugger_wep_gml_dslugwall() {
move_bounce_solid(id);
;
speed -= (5) * timescale;
;
speed += ((5 * scrHMGetSkill(15))) * timescale;
;
image_angle = direction;
;
}

// IGotGunz/Delta Slugger.wep.gml::dslugdraw
function hm_IGotGunz_Delta_Slugger_wep_gml_dslugdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::__load
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml___load() {

}

// IGotGunz/Delta Splinter Gun.wep.gml::init
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/delta splinter gun"].sprite = scrHMIGotGunzSpriteWeapon121("DeltaSplinterGun.png", 0, 4);
;
global.hm_module_vars[$ "weapon:igotgunz/delta splinter gun"].sprsplinter = scrHMIGotGunzSprite121("DeltaSplinter.png", 3, 0, 0);
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_name
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_name() {
return "DELTA SPLINTER GUN";
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/delta splinter gun"].sprite;
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_type
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_auto
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_load
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_load() {
return 14;
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_cost
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_melee
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_melee() {
return false;
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_laser_sight
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_laser_sight() {
return true;
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_swap
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_swap() {
return sndSwapBow;
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_area
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_area() {
return 24;
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_text
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_text() {
return "UNLIMITED SPLINTERS";
;
}

// IGotGunz/Delta Splinter Gun.wep.gml::weapon_fire
function hm_IGotGunz_Delta_Splinter_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 5), 5);
;
scrHMSoundPlay(sndSplinterPistol);
;
for (i = 8; (i <= 24); i += 4) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Splinter)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 2), 2) * __hm_other4.accuracy));
;
var __hm_other5=scrHMOther(other);
speed = (__hm_other5.i) * timescale;
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/delta splinter gun"].sprsplinter;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Digger Machinegun.wep.gml::__load
function hm_IGotGunz_Digger_Machinegun_wep_gml___load() {

}

// IGotGunz/Digger Machinegun.wep.gml::init
function hm_IGotGunz_Digger_Machinegun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/digger machinegun"].sprite = scrHMIGotGunzSpriteWeapon121("DiggerMachinegunTHX.png", 2, 3);
;
global.hm_module_vars[$ "weapon:igotgunz/digger machinegun"].sprdigger = scrHMIGotGunzSprite121("DiggerTHX.png", 2, 8, 8);
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_name
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_name() {
return "DIGGER MACHINEGUN";
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_sprt
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/digger machinegun"].sprite;
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_type
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_auto
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_load
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_load() {
return 3;
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_cost
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_swap
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_swap() {
return sndSwapPistol;
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_area
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_area() {
return 11;
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_text
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_text() {
return "TUNNEL VISION";
;
}

// IGotGunz/Digger Machinegun.wep.gml::weapon_fire
function hm_IGotGunz_Digger_Machinegun_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 4);
;
scrHMSoundPitchVolume(sndHeavyRevolver, 2, 0.9);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/digger machinegun"].sprdigger;
;
mask_index = mskBullet1;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 12), 12) * __hm_other4.accuracy));
;
image_angle = direction;
;
damage = 5;
;
typ = 1;
;
var __hm_other5=scrHMOther(other);
creator = __hm_other5;
;
knockback_speed = (2) * timescale;
;
speed = (12) * timescale;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
on_step = scrHMScriptRef(hm_IGotGunz_Digger_Machinegun_wep_gml_dgstep);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Digger_Machinegun_wep_gml_dghit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Digger_Machinegun_wep_gml_dgwall);
;
on_anim = scrHMScriptRef(hm_IGotGunz_Digger_Machinegun_wep_gml_dganim);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Digger Machinegun.wep.gml::dgstep
function hm_IGotGunz_Digger_Machinegun_wep_gml_dgstep() {
if ((irandom(2) == 1)) {
instance_create(x, y, Dust);
}
}

// IGotGunz/Digger Machinegun.wep.gml::dghit
function hm_IGotGunz_Digger_Machinegun_wep_gml_dghit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
if (((scrHMOther(other)).hp > 0)) {
instance_destroy();
}
}

// IGotGunz/Digger Machinegun.wep.gml::dgwall
function hm_IGotGunz_Digger_Machinegun_wep_gml_dgwall() {
{ var __hm_with1 = scrHMInstances((scrHMOther(other))), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
instance_create(x, y, FloorExplo);
;
instance_destroy();
;
}
}
if(__hm_break3) break;
}}
instance_destroy();
;
}

// IGotGunz/Digger Machinegun.wep.gml::dganim
function hm_IGotGunz_Digger_Machinegun_wep_gml_dganim() {
image_speed = (0) * timescale;
;
image_index = 1;
;
}

// IGotGunz/Digger Pistol.wep.gml::__load
function hm_IGotGunz_Digger_Pistol_wep_gml___load() {

}

// IGotGunz/Digger Pistol.wep.gml::init
function hm_IGotGunz_Digger_Pistol_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/digger pistol"].sprite = scrHMIGotGunzSpriteWeapon121("DiggerPistolTHX.png", 1, 2);
;
global.hm_module_vars[$ "weapon:igotgunz/digger pistol"].sprdigger = scrHMIGotGunzSprite121("DiggerTHX.png", 2, 8, 8);
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_name
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_name() {
return "DIGGER PISTOL";
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_sprt
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/digger pistol"].sprite;
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_type
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_auto
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_load
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_load() {
return 5;
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_cost
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_swap
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_swap() {
return sndSwapPistol;
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_area
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_area() {
return 5;
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_text
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_text() {
return "SECRET TUNNEL";
;
}

// IGotGunz/Digger Pistol.wep.gml::weapon_fire
function hm_IGotGunz_Digger_Pistol_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 4);
;
scrHMSoundPitchVolume(sndHeavyRevolver, 2, 0.9);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/digger pistol"].sprdigger;
;
mask_index = mskBullet1;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
damage = 5;
;
knockback_speed = (2) * timescale;
;
typ = 1;
;
var __hm_other5=scrHMOther(other);
creator = __hm_other5;
;
speed = (12) * timescale;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
on_step = scrHMScriptRef(hm_IGotGunz_Digger_Pistol_wep_gml_dgstep);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Digger_Pistol_wep_gml_dghit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Digger_Pistol_wep_gml_dgwall);
;
on_anim = scrHMScriptRef(hm_IGotGunz_Digger_Pistol_wep_gml_dganim);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Digger Pistol.wep.gml::dgstep
function hm_IGotGunz_Digger_Pistol_wep_gml_dgstep() {
if ((irandom(2) == 1)) {
instance_create(x, y, Dust);
}
}

// IGotGunz/Digger Pistol.wep.gml::dghit
function hm_IGotGunz_Digger_Pistol_wep_gml_dghit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
if (((scrHMOther(other)).hp > 0)) {
instance_destroy();
}
}

// IGotGunz/Digger Pistol.wep.gml::dgwall
function hm_IGotGunz_Digger_Pistol_wep_gml_dgwall() {
{ var __hm_with1 = scrHMInstances((scrHMOther(other))), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
instance_create(x, y, FloorExplo);
;
instance_destroy();
;
}
}
if(__hm_break3) break;
}}
instance_destroy();
;
}

// IGotGunz/Digger Pistol.wep.gml::dganim
function hm_IGotGunz_Digger_Pistol_wep_gml_dganim() {
image_speed = (0) * timescale;
;
image_index = 1;
;
}

// IGotGunz/Digger Rifle.wep.gml::__load
function hm_IGotGunz_Digger_Rifle_wep_gml___load() {

}

// IGotGunz/Digger Rifle.wep.gml::init
function hm_IGotGunz_Digger_Rifle_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/digger rifle"].sprite = scrHMIGotGunzSpriteWeapon121("DiggerRifleTHX.png", 4, 5);
;
global.hm_module_vars[$ "weapon:igotgunz/digger rifle"].sprdigger = scrHMIGotGunzSprite121("DiggerTHX.png", 2, 8, 8);
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_name
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_name() {
return "DIGGER RIFLE";
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_sprt
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/digger rifle"].sprite;
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_type
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_auto
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_load
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_load() {
return 8;
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_cost
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_cost() {
return 6;
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_swap
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_area
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_area() {
return 7;
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_text
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_text() {
return "NO COVER";
;
}

// IGotGunz/Digger Rifle.wep.gml::weapon_fire
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Digger_Rifle_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 7, []);
}
function hm_IGotGunz_Digger_Rifle_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Digger_Rifle_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Digger Rifle.wep.gml:33
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Digger Rifle.wep.gml:59
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Digger Rifle.wep.gml:59
_hm.wait_ticks=max(0,2); _hm.pc=3; return;
break;
case 5: // IGotGunz/Digger Rifle.wep.gml:37
{
scrHMWeaponPost(4, (- 4), 4);
;
scrHMSoundPitchVolume(sndMachinegun, 2, 1);
;
{ var __hm_with2 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/digger rifle"].sprdigger;
;
mask_index = mskBullet1;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 3), 3) * __hm_other5.accuracy));
;
image_angle = direction;
;
damage = 5;
;
knockback_speed = (2) * timescale;
;
speed = (12) * timescale;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
var __hm_other7=scrHMOther(other);
team = __hm_other7.team;
;
on_step = scrHMScriptRef(hm_IGotGunz_Digger_Rifle_wep_gml_dgstep);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Digger_Rifle_wep_gml_dghit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Digger_Rifle_wep_gml_dgwall);
;
on_anim = scrHMScriptRef(hm_IGotGunz_Digger_Rifle_wep_gml_dganim);
;
}
}
if(__hm_break4) break;
}}
}
_hm.pc=4;
break;
case 6: // IGotGunz/Digger Rifle.wep.gml:35
_hm.pc = (instance_exists(_hm.scope)) ? 5 : 2;
break;
case 1: // IGotGunz/Digger Rifle.wep.gml:33
_hm.pc=(_hm.vars.__hm_repeat1>0)?6:0;
break;
case 7: // IGotGunz/Digger Rifle.wep.gml:33
_hm.vars.__hm_repeat1=round(3); _hm.pc=1;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Digger Rifle.wep.gml::dgstep
function hm_IGotGunz_Digger_Rifle_wep_gml_dgstep() {
if ((irandom(2) == 1)) {
instance_create(x, y, Dust);
}
}

// IGotGunz/Digger Rifle.wep.gml::dghit
function hm_IGotGunz_Digger_Rifle_wep_gml_dghit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
if (((scrHMOther(other)).hp > 0)) {
instance_destroy();
}
}

// IGotGunz/Digger Rifle.wep.gml::dgwall
function hm_IGotGunz_Digger_Rifle_wep_gml_dgwall() {
{ var __hm_with1 = scrHMInstances((scrHMOther(other))), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
instance_create(x, y, FloorExplo);
;
instance_destroy();
;
}
}
if(__hm_break3) break;
}}
instance_destroy();
;
}

// IGotGunz/Digger Rifle.wep.gml::dganim
function hm_IGotGunz_Digger_Rifle_wep_gml_dganim() {
image_speed = (0) * timescale;
;
image_index = 1;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::__load
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml___load() {

}

// IGotGunz/Dynamite Pickaxe.wep.gml::init
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/dynamite pickaxe"].sprite = scrHMIGotGunzSpriteWeapon121("DynamitePickaxe.png", 5, 9);
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_name
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_name() {
return "DYNAMITE PICKAXE";
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_sprt
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/dynamite pickaxe"].sprite;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_type
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_type() {
return 4;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_auto
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_melee
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_melee() {
return true;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_load
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_load() {
return 30;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_cost
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_swap
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_swap() {
return sndSwapHammer;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_area
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_area() {
return 10;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_gold
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_gold() {
return 0;
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_text
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_text() {
return "EXPERT DEMOLITION";
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::weapon_fire
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndShovel, 0.6, 1);
;
scrHMWeaponPost(0, 4, 12);
;
for (i = (- 25); (i <= 25); i += 50) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), (y + lengthdir_y((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), Slash)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
speed = ((2 * (scrHMGetSkill(13) + 2))) * timescale;
;
sprite_index = sprHeavySlash;
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
damage = 30;
;
breaker = 1;
;
}
}
if(__hm_break3) break;
}}
{ var __hm_with7 = scrHMInstances(instance_create((x + lengthdir_x((48 + (scrHMGetSkill(13) * 12)), (gunangle + (i * accuracy)))), (y + lengthdir_y((48 + (scrHMGetSkill(13) * 12)), (gunangle + (i * accuracy)))), Explosion)), __hm_break9=false;
for (var __hm_index8=0; __hm_index8<array_length(__hm_with7); ++__hm_index8) {
if(instance_exists(__hm_with7[__hm_index8])) with (__hm_with7[__hm_index8]) {
{
hitid = [sprite_index, "EXPLOSION"];
;
var __hm_other10=scrHMOther(other);
creator = __hm_other10;
;
}
}
if(__hm_break9) break;
}}
}
wepangle = (- wepangle);
;
scrHMMotionAdd(gunangle, 3.5);
;
}

// IGotGunz/Dynamite Pickaxe.wep.gml::step
function hm_IGotGunz_Dynamite_Pickaxe_wep_gml_step() {
{ var __hm_with1 = scrHMInstances(Slash), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
if ((scrHMVariableExists(id, "breaker") && (walled == 1))) {
{
walled = 0;
;
{ var __hm_with4 = scrHMInstances(Wall), __hm_break6=false;
for (var __hm_index5=0; __hm_index5<array_length(__hm_with4); ++__hm_index5) {
if(instance_exists(__hm_with4[__hm_index5])) with (__hm_with4[__hm_index5]) {
{
if (place_meeting(x, y, (scrHMOther(other)))) {
{
instance_create(x, y, FloorExplo);
;
instance_destroy();
;
}
}
}
}
if(__hm_break6) break;
}}
}
}
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Energy Knife Gun.wep.gml::__load
function hm_IGotGunz_Energy_Knife_Gun_wep_gml___load() {

}

// IGotGunz/Energy Knife Gun.wep.gml::init
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/energy knife gun"].sprite = scrHMIGotGunzSpriteWeapon121("EnergyKnifeGun.png", 1, 4);
;
global.hm_module_vars[$ "weapon:igotgunz/energy knife gun"].sprshank = scrHMIGotGunzSprite121("EnergyKnifeShank.png", 4, 16, 8);
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_name
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_name() {
return "ENERGY KNIFE GUN";
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/energy knife gun"].sprite;
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_type
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_melee
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_auto
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_load
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_load() {
return 8;
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_cost
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_swap
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_area
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_area() {
return 13;
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_text
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_text() {
return "LONG-RANGE MELEE";
;
}

// IGotGunz/Energy Knife Gun.wep.gml::weapon_fire
function hm_IGotGunz_Energy_Knife_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 6);
;
scrHMSoundPlay(sndLaser);
;
scrHMSoundPlay(sndEnergyScrewdriver);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, EnergyShank)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (18) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 6), 6) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/energy knife gun"].sprshank;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Firing Squad.wep.gml::__load
function hm_IGotGunz_Firing_Squad_wep_gml___load() {

}

// IGotGunz/Firing Squad.wep.gml::init
function hm_IGotGunz_Firing_Squad_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/firing squad"].sprite = scrHMIGotGunzSpriteWeapon121("FiringSquad.png", 5, 12);
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_name
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_name() {
return "FIRING SQUAD";
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_sprt
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/firing squad"].sprite;
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_type
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_auto
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_load
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_load() {
return 6;
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_cost
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_cost() {
return 5;
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_swap
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_area
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_area() {
return 5;
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_text
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_text() {
return "WALL OF BULLETS";
;
}

// IGotGunz/Firing Squad.wep.gml::weapon_fire
function hm_IGotGunz_Firing_Squad_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 6);
;
scrHMSoundPlay(sndTripleMachinegun);
;
repeat (5) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Shell)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
scrHMMotionAdd(((__hm_other4.gunangle + (__hm_other4.right * 90)) + random_range((- 40), 40)), random_range(2, 4));
;
}
}
if(__hm_break3) break;
}}
}
for (i = (- 20); (i <= 20); i += 10) {
{ var __hm_with5 = scrHMInstances(instance_create((x + lengthdir_x((i * accuracy), (gunangle + 90))), (y + lengthdir_y((i * accuracy), (gunangle + 90))), Bullet1)), __hm_break7=false;
for (var __hm_index6=0; __hm_index6<array_length(__hm_with5); ++__hm_index6) {
if(instance_exists(__hm_with5[__hm_index6])) with (__hm_with5[__hm_index6]) {
{
var __hm_other8=scrHMOther(other);
direction = __hm_other8.gunangle;
;
image_angle = direction;
;
speed = (16) * timescale;
;
var __hm_other9=scrHMOther(other);
team = __hm_other9.team;
;
var __hm_other10=scrHMOther(other);
creator = __hm_other10;
;
}
}
if(__hm_break7) break;
}}
}
}

// IGotGunz/Flame Slugger.wep.gml::__load
function hm_IGotGunz_Flame_Slugger_wep_gml___load() {

}

// IGotGunz/Flame Slugger.wep.gml::init
function hm_IGotGunz_Flame_Slugger_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/flame slugger"].sprite = scrHMIGotGunzSpriteWeapon121("FlameSlugger.png", 2, 2);
;
global.hm_module_vars[$ "weapon:igotgunz/flame slugger"].sprFlameSlug = scrHMIGotGunzSprite121("FlameSlug.png", 2, 12, 12);
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_name
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_name() {
return "FLAME SLUGGER";
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_sprt
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/flame slugger"].sprite;
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_type
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_type() {
return 2;
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_auto
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_load
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_load() {
return 25;
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_cost
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_swap
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_swap() {
return sndSwapShotgun;
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_area
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_area() {
return 5;
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_text
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_text() {
return "HOT STUFF";
;
}

// IGotGunz/Flame Slugger.wep.gml::weapon_fire
function hm_IGotGunz_Flame_Slugger_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 7), 6);
scrHMSoundPitchVolume(sndSlugger, 0.8, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/flame slugger"].sprFlameSlug;
;
mask_index = mskBullet2;
;
speed = ((16 + random(2))) * timescale;
;
friction = (1) * (timescale * timescale);
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 20;
;
knockback_speed = (5) * timescale;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_step = scrHMScriptRef(hm_IGotGunz_Flame_Slugger_wep_gml_fslugstep);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Flame_Slugger_wep_gml_fslugdestroy);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Flame_Slugger_wep_gml_fslugwall);
;
firetimer = 3;
;
on_anim = scrHMScriptRef(hm_IGotGunz_Flame_Slugger_wep_gml_fsluganim);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Flame_Slugger_wep_gml_fslugdraw);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Flame Slugger.wep.gml::fslugstep
function hm_IGotGunz_Flame_Slugger_wep_gml_fslugstep() {
firetimer -= 1;
;
if ((firetimer == 0)) {
{
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Flame)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
}
}
if(__hm_break3) break;
}}
firetimer = 3;
;
}
}
if (((speed / timescale) <= 0)) {
instance_destroy();
}
}

// IGotGunz/Flame Slugger.wep.gml::fslugdestroy
function hm_IGotGunz_Flame_Slugger_wep_gml_fslugdestroy() {
for (i = 0; (i < 360); i += 36) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Flame)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (2) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.direction + __hm_other4.i);
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Flame Slugger.wep.gml::fsluganim
function hm_IGotGunz_Flame_Slugger_wep_gml_fsluganim() {
image_index = 1;
;
image_speed = (0) * timescale;
;
damage -= 2;
;
}

// IGotGunz/Flame Slugger.wep.gml::fslugwall
function hm_IGotGunz_Flame_Slugger_wep_gml_fslugwall() {
if ((scrHMGetSkill(15) && (!scrHMVariableExists(id, "bounced")))) {
{
move_bounce_solid(id);
;
speed += (3) * timescale;
;
image_angle = direction;
;
bounced = 1;
;
}
} else {
instance_destroy();
}
;
}

// IGotGunz/Flame Slugger.wep.gml::fslugdraw
function hm_IGotGunz_Flame_Slugger_wep_gml_fslugdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::__load
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml___load() {

}

// IGotGunz/Gatling Flame Slugger.wep.gml::init
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/gatling flame slugger"].sprite = scrHMIGotGunzSpriteWeapon121("GatlingFlameSlugger.png", 0, 2);
;
global.hm_module_vars[$ "weapon:igotgunz/gatling flame slugger"].sprFlameSlug = scrHMIGotGunzSprite121("FlameSlug.png", 2, 12, 12);
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_name
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_name() {
return "GATLING FLAME SLUGGER";
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_sprt
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/gatling flame slugger"].sprite;
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_type
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_type() {
return 2;
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_auto
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_load
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_load() {
return 8;
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_cost
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_swap
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_swap() {
return sndSwapShotgun;
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_area
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_area() {
return 10;
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_text
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_text() {
return "HOT STUFF";
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::weapon_fire
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 7), 6);
scrHMSoundPitchVolume(sndSlugger, 0.8, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/gatling flame slugger"].sprFlameSlug;
;
mask_index = mskBullet2;
;
speed = ((14 + random(4))) * timescale;
;
friction = (1) * (timescale * timescale);
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 5), 5) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 20;
;
knockback_speed = (5) * timescale;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_step = scrHMScriptRef(hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fslugstep);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fslugdestroy);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fslugwall);
;
firetimer = 3;
;
on_anim = scrHMScriptRef(hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fsluganim);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fslugdraw);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Gatling Flame Slugger.wep.gml::fslugstep
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fslugstep() {
firetimer -= 1;
;
if ((firetimer == 0)) {
{
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Flame)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
}
}
if(__hm_break3) break;
}}
firetimer = 3;
;
}
}
if (((speed / timescale) <= 0)) {
instance_destroy();
}
}

// IGotGunz/Gatling Flame Slugger.wep.gml::fslugdestroy
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fslugdestroy() {
for (i = 0; (i < 360); i += 36) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Flame)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (2) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.direction + __hm_other4.i);
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Gatling Flame Slugger.wep.gml::fsluganim
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fsluganim() {
image_index = 1;
;
image_speed = (0) * timescale;
;
damage -= 2;
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::fslugwall
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fslugwall() {
if ((scrHMGetSkill(15) && (!scrHMVariableExists(id, "bounced")))) {
{
move_bounce_solid(id);
;
speed += (3) * timescale;
;
image_angle = direction;
;
bounced = 1;
;
}
} else {
instance_destroy();
}
;
}

// IGotGunz/Gatling Flame Slugger.wep.gml::fslugdraw
function hm_IGotGunz_Gatling_Flame_Slugger_wep_gml_fslugdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Golden Blaster.wep.gml::__load
function hm_IGotGunz_Golden_Blaster_wep_gml___load() {

}

// IGotGunz/Golden Blaster.wep.gml::init
function hm_IGotGunz_Golden_Blaster_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden blaster"].sprite = scrHMIGotGunzSpriteWeapon121("GoldenBlaster.png", 0, 2);
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_name
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_name() {
return "GOLDEN BLASTER";
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_sprt
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden blaster"].sprite;
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_type
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_auto
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_load
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_load() {
return 10;
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_cost
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_swap
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapEnergy;
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_area
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_area() {
return 17;
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_text
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_text() {
return "@yBRIGHT FUTURE";
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_gold
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_gold() {
return true;
;
}

// IGotGunz/Golden Blaster.wep.gml::weapon_fire
function hm_IGotGunz_Golden_Blaster_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 6);
if (scrHMGetSkill(17)) {
scrHMSoundPlay(sndLaserUpg);
} else {
scrHMSoundPlay(sndLaser);
}
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, UltraBullet)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (12) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 15;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
image_yscale *= 0.75;
;
if (scrHMGetSkill(17)) {
{
image_xscale *= 1.4;
;
image_yscale *= 1.4;
;
damage = 20;
;
}
}
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Golden Cracker.wep.gml::__load
function hm_IGotGunz_Golden_Cracker_wep_gml___load() {

}

// IGotGunz/Golden Cracker.wep.gml::init
function hm_IGotGunz_Golden_Cracker_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden cracker"].sprite = scrHMIGotGunzSpriteWeapon121("GoldenCracker.png", 2, 5);
;
global.hm_module_vars[$ "weapon:igotgunz/golden cracker"].sprbullet = scrHMIGotGunzSprite121("CrackerBullet.png", 2, 8, 8);
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_name
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_name() {
return "GOLDEN CRACKER";
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_sprt
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden cracker"].sprite;
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_type
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_auto
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_load
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_load() {
return 16;
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_cost
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_cost() {
return 3;
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_gold
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_gold() {
return 1;
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_swap
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapMachinegun;
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_area
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_area() {
return 4;
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_text
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_text() {
return "@yBROKEN METAL";
;
}

// IGotGunz/Golden Cracker.wep.gml::weapon_fire
function hm_IGotGunz_Golden_Cracker_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 6);
;
scrHMSoundPitchVolume(sndFlakCannon, 2, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (10) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/golden cracker"].sprbullet;
;
mask_index = mskFlakBullet;
;
damage = 6;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_hit = scrHMScriptRef(hm_IGotGunz_Golden_Cracker_wep_gml_crackhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Golden_Cracker_wep_gml_crackwall);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Golden_Cracker_wep_gml_crackdraw);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Golden_Cracker_wep_gml_crackdest);
;
on_step = scrHMScriptRef(hm_IGotGunz_Golden_Cracker_wep_gml_crackstep);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Golden Cracker.wep.gml::crackdraw
function hm_IGotGunz_Golden_Cracker_wep_gml_crackdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Golden Cracker.wep.gml::crackstep
function hm_IGotGunz_Golden_Cracker_wep_gml_crackstep() {
if ((irandom(3) == 1)) {
instance_create(x, y, Smoke);
}
}

// IGotGunz/Golden Cracker.wep.gml::crackhit
function hm_IGotGunz_Golden_Cracker_wep_gml_crackhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Golden Cracker.wep.gml::crackwall
function hm_IGotGunz_Golden_Cracker_wep_gml_crackwall() {
instance_destroy();
;
}

// IGotGunz/Golden Cracker.wep.gml::crackdest
function hm_IGotGunz_Golden_Cracker_wep_gml_crackdest() {
scrHMSoundPitchVolume(sndFlakExplode, 2, 1);
;
for (i = 0; (i <= 250); i += 50) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.direction + __hm_other4.i) + random_range((- 30), 30));
;
image_angle = direction;
;
speed = (12) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Golden Flame Slugger.wep.gml::__load
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml___load() {

}

// IGotGunz/Golden Flame Slugger.wep.gml::init
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden flame slugger"].sprite = scrHMIGotGunzSpriteWeapon121("GoldenFlameSlugger.png", 2, 2);
;
global.hm_module_vars[$ "weapon:igotgunz/golden flame slugger"].sprFlameSlug = scrHMIGotGunzSprite121("FlameSlug.png", 2, 12, 12);
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_name
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_name() {
return "GOLDEN FLAME SLUGGER";
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_sprt
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden flame slugger"].sprite;
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_type
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_type() {
return 2;
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_auto
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_load
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_load() {
return 22;
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_cost
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_swap
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapShotgun;
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_area
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_area() {
return 17;
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_text
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_text() {
return "@yGOLDSMITHING";
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_gold
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_gold() {
return true;
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::weapon_fire
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 7), 6);
scrHMSoundPitchVolume(sndSlugger, 0.8, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/golden flame slugger"].sprFlameSlug;
;
mask_index = mskBullet2;
;
speed = ((16 + random(2))) * timescale;
;
friction = (1) * (timescale * timescale);
;
typ = 1;
;
var __hm_other4=scrHMOther(other);
creator = __hm_other4;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 3), 3) * __hm_other5.accuracy));
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
damage = 20;
;
knockback_speed = (5) * timescale;
;
on_step = scrHMScriptRef(hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fslugstep);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fslugdestroy);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fslugwall);
;
firetimer = 3;
;
on_anim = scrHMScriptRef(hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fsluganim);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fslugdraw);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Golden Flame Slugger.wep.gml::fslugstep
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fslugstep() {
firetimer -= 1;
;
if ((firetimer == 0)) {
{
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Flame)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
}
}
if(__hm_break3) break;
}}
firetimer = 3;
;
}
}
if (((speed / timescale) <= 0)) {
instance_destroy();
}
}

// IGotGunz/Golden Flame Slugger.wep.gml::fslugdestroy
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fslugdestroy() {
for (i = 0; (i < 360); i += 36) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Flame)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (2) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.direction + __hm_other4.i);
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Golden Flame Slugger.wep.gml::fsluganim
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fsluganim() {
image_index = 1;
;
image_speed = (0) * timescale;
;
damage -= 2;
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::fslugwall
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fslugwall() {
if ((scrHMGetSkill(15) && (!scrHMVariableExists(id, "bounced")))) {
{
move_bounce_solid(id);
;
speed += (3) * timescale;
;
image_angle = direction;
;
bounced = 1;
;
}
} else {
instance_destroy();
}
;
}

// IGotGunz/Golden Flame Slugger.wep.gml::fslugdraw
function hm_IGotGunz_Golden_Flame_Slugger_wep_gml_fslugdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Golden Knife Gun.wep.gml::__load
function hm_IGotGunz_Golden_Knife_Gun_wep_gml___load() {

}

// IGotGunz/Golden Knife Gun.wep.gml::init
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden knife gun"].sprite = scrHMIGotGunzSpriteWeapon121("GoldenKnifeGun.png", 1, 4);
;
global.hm_module_vars[$ "weapon:igotgunz/golden knife gun"].sprshank = scrHMIGotGunzSprite121("KnifeShank.png", 4, 16, 8);
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_name
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_name() {
return "GOLDEN KNIFE GUN";
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden knife gun"].sprite;
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_type
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_melee
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_auto
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_load
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_load() {
return 5;
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_cost
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_swap
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapMotorized;
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_area
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_area() {
return 17;
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_gold
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_gold() {
return true;
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_text
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_text() {
return "@yVERY REALISTIC GAMEPLAY";
;
}

// IGotGunz/Golden Knife Gun.wep.gml::weapon_fire
function hm_IGotGunz_Golden_Knife_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 6);
;
scrHMSoundPlay(sndPistol);
;
scrHMSoundPlay(sndScrewdriver);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Shank)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (18) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 6), 6) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/golden knife gun"].sprshank;
;
canfix = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::__load
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml___load() {

}

// IGotGunz/Golden Super Frog Blaster.wep.gml::init
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden super frog blaster"].sprite = scrHMIGotGunzSpriteWeapon121("GoldenSuperFrogBlaster.png", 0, 6);
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_name
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_name() {
return "GOLDEN SUPER FROG BLASTER";
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_sprt
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden super frog blaster"].sprite;
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_type
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_auto
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_load
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_load() {
return 19;
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_cost
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_cost() {
return 8;
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_swap
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapMachinegun;
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_area
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_area() {
return (- 1);
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_gold
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_gold() {
return true;
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_text
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_text() {
return "HEIL FROSCH";
;
}

// IGotGunz/Golden Super Frog Blaster.wep.gml::weapon_fire
function hm_IGotGunz_Golden_Super_Frog_Blaster_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 12);
;
scrHMSoundPitchVolume(sndGoldFrogPistol, 0.7, 1);
;
repeat (4) {
for (i = (- 30); (i < 20); i += 10) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, EnemyBullet2)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy)) + (random_range((- 2), 2) * __hm_other4.accuracy));
;
image_angle = direction;
;
speed = (random_range(6, 12)) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}
}
scrHMMotionAdd(gunangle, (- 4));
;
}

// IGotGunz/Grenade Minigun.wep.gml::__load
function hm_IGotGunz_Grenade_Minigun_wep_gml___load() {

}

// IGotGunz/Grenade Minigun.wep.gml::init
function hm_IGotGunz_Grenade_Minigun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/grenade minigun"].sprite = scrHMIGotGunzSpriteWeapon121("GrenadeMinigun.png", 4, 4);
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_name
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_name() {
return "GRENADE MINIGUN";
;
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_sprt
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/grenade minigun"].sprite;
;
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_type
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_type() {
return 4;
;
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_auto
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_load
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_load() {
return 12;
;
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_cost
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_swap
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_swap() {
return sndSwapExplosive;
;
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_area
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_area() {
return 15;
;
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_text
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_text() {
return "WHOA THERE JAWNSON";
;
}

// IGotGunz/Grenade Minigun.wep.gml::weapon_fire
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 7, []);
}
function hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Grenade_Minigun_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Grenade Minigun.wep.gml:33
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Grenade Minigun.wep.gml:47
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Grenade Minigun.wep.gml:47
_hm.wait_ticks=max(0,3); _hm.pc=3; return;
break;
case 5: // IGotGunz/Grenade Minigun.wep.gml:37
{
scrHMWeaponPost(4, 4, (- 4));
;
scrHMSoundPlay(sndGrenadeRifle);
;
{ var __hm_with2 = scrHMInstances(instance_create(x, y, SmallGrenade)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
speed = (14) * timescale;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 16), 16) * __hm_other5.accuracy));
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
}
}
if(__hm_break4) break;
}}
}
_hm.pc=4;
break;
case 6: // IGotGunz/Grenade Minigun.wep.gml:35
_hm.pc = (instance_exists(Player)) ? 5 : 2;
break;
case 1: // IGotGunz/Grenade Minigun.wep.gml:33
_hm.pc=(_hm.vars.__hm_repeat1>0)?6:0;
break;
case 7: // IGotGunz/Grenade Minigun.wep.gml:33
_hm.vars.__hm_repeat1=round(4); _hm.pc=1;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Guardian Gun.wep.gml::__load
function hm_IGotGunz_Guardian_Gun_wep_gml___load() {

}

// IGotGunz/Guardian Gun.wep.gml::init
function hm_IGotGunz_Guardian_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/guardian gun"].sprite = scrHMIGotGunzSpriteWeapon121("GuardianGun.png", 0, 2);
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_name
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_name() {
return "GUARDIAN GUN";
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/guardian gun"].sprite;
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_type
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_melee
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_auto
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_load
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_load() {
return 23;
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_cost
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_rads
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_rads() {
return 4;
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_swap
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_area
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_area() {
return 13;
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_text
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_text() {
return "MAGITECH";
;
}

// IGotGunz/Guardian Gun.wep.gml::weapon_fire
function hm_IGotGunz_Guardian_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 4);
;
scrHMSoundPlay(sndGuardianFire);
;
for (i = (- 20); (i <= 20); i += 20) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, GuardianBullet)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (4) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Guardian Rifle.wep.gml::__load
function hm_IGotGunz_Guardian_Rifle_wep_gml___load() {

}

// IGotGunz/Guardian Rifle.wep.gml::init
function hm_IGotGunz_Guardian_Rifle_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/guardian rifle"].sprite = scrHMIGotGunzSpriteWeapon121("GuardianRifle.png", 6, 2);
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_name
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_name() {
return "GUARDIAN RIFLE";
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_sprt
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/guardian rifle"].sprite;
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_type
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_melee
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_auto
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_load
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_load() {
return 9;
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_cost
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_rads
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_rads() {
return 6;
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_swap
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_area
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_area() {
return 13;
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_text
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_text() {
return "ANCIENT TECHNOLOGY";
;
}

// IGotGunz/Guardian Rifle.wep.gml::weapon_fire
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 7, []);
}
function hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Guardian_Rifle_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Guardian Rifle.wep.gml:39
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Guardian Rifle.wep.gml:55
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Guardian Rifle.wep.gml:55
_hm.wait_ticks=max(0,2); _hm.pc=3; return;
break;
case 5: // IGotGunz/Guardian Rifle.wep.gml:43
{
scrHMWeaponPost(4, (- 4), 6);
scrHMSoundPlay(sndGuardianFire);
;
{ var __hm_with2 = scrHMInstances(instance_create(x, y, EnemyBullet2)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
speed = (14) * timescale;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 2), 2) * __hm_other5.accuracy));
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
damage = 9;
;
sprite_index = sprBigGuardianBullet;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
}
}
if(__hm_break4) break;
}}
}
_hm.pc=4;
break;
case 6: // IGotGunz/Guardian Rifle.wep.gml:41
_hm.pc = (instance_exists(_hm.scope)) ? 5 : 2;
break;
case 1: // IGotGunz/Guardian Rifle.wep.gml:39
_hm.pc=(_hm.vars.__hm_repeat1>0)?6:0;
break;
case 7: // IGotGunz/Guardian Rifle.wep.gml:39
_hm.vars.__hm_repeat1=round(3); _hm.pc=1;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Hatchet.wep.gml::__load
function hm_IGotGunz_Hatchet_wep_gml___load() {

}

// IGotGunz/Hatchet.wep.gml::init
function hm_IGotGunz_Hatchet_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/hatchet"].sprite = scrHMIGotGunzSpriteWeapon121("Hatchet.png", 0, 5);
;
}

// IGotGunz/Hatchet.wep.gml::weapon_name
function hm_IGotGunz_Hatchet_wep_gml_weapon_name() {
return "HATCHET";
;
}

// IGotGunz/Hatchet.wep.gml::weapon_sprt
function hm_IGotGunz_Hatchet_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/hatchet"].sprite;
;
}

// IGotGunz/Hatchet.wep.gml::weapon_type
function hm_IGotGunz_Hatchet_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Hatchet.wep.gml::weapon_auto
function hm_IGotGunz_Hatchet_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Hatchet.wep.gml::weapon_melee
function hm_IGotGunz_Hatchet_wep_gml_weapon_melee() {
return true;
;
}

// IGotGunz/Hatchet.wep.gml::weapon_load
function hm_IGotGunz_Hatchet_wep_gml_weapon_load() {
return 24;
;
}

// IGotGunz/Hatchet.wep.gml::weapon_cost
function hm_IGotGunz_Hatchet_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Hatchet.wep.gml::weapon_swap
function hm_IGotGunz_Hatchet_wep_gml_weapon_swap() {
return sndSwapSword;
;
}

// IGotGunz/Hatchet.wep.gml::weapon_area
function hm_IGotGunz_Hatchet_wep_gml_weapon_area() {
return 5;
;
}

// IGotGunz/Hatchet.wep.gml::weapon_gold
function hm_IGotGunz_Hatchet_wep_gml_weapon_gold() {
return 0;
;
}

// IGotGunz/Hatchet.wep.gml::weapon_text
function hm_IGotGunz_Hatchet_wep_gml_weapon_text() {
return "EXTREME WOODCUTTING";
;
}

// IGotGunz/Hatchet.wep.gml::weapon_fire
function hm_IGotGunz_Hatchet_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndShovel, 1.5, 1);
;
scrHMWeaponPost(0, 4, 12);
;
for (i = (- 40); (i <= 40); i += 20) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), (y + lengthdir_y((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), Shank)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
speed = ((2 * (scrHMGetSkill(13) + 2))) * timescale;
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 18;
;
canfix = 0;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}
wepangle = (- wepangle);
;
scrHMMotionAdd(gunangle, 3.5);
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::__load
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml___load() {

}

// IGotGunz/Heavy Disc Gun.wep.gml::init
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/heavy disc gun"].sprite = scrHMIGotGunzSpriteWeapon121("HeavyDiscGun.png", 2, 4);
;
global.hm_module_vars[$ "weapon:igotgunz/heavy disc gun"].sprdisc = scrHMIGotGunzSprite121("HeavyDisc.png", 2, 6, 6);
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_name
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_name() {
return "HEAVY DISC GUN";
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/heavy disc gun"].sprite;
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_type
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_type() {
return 3;
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_melee
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_auto
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_load
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_load() {
return 25;
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_cost
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_swap
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_swap() {
return sndSwapBow;
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_area
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_area() {
return 12;
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_text
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_text() {
return "I AM SO SO SORRY";
;
}

// IGotGunz/Heavy Disc Gun.wep.gml::weapon_fire
function hm_IGotGunz_Heavy_Disc_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 6);
;
scrHMSoundPitchVolume(sndDiscgun, 0.6, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(12, gunangle)), (y + lengthdir_y(12, gunangle)), Disc)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (4.5) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 2), 2) * __hm_other4.accuracy));
;
image_angle = direction;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/heavy disc gun"].sprdisc;
;
damage = 30;
;
var __hm_other5=scrHMOther(other);
creator = __hm_other5;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Hyper Flak Cannon.wep.gml::__load
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml___load() {

}

// IGotGunz/Hyper Flak Cannon.wep.gml::init
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/hyper flak cannon"].sprite = scrHMIGotGunzSpriteWeapon121("HyperFlakCannon.png", 2, 4);
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_name
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_name() {
return "HYPER FLAK CANNON";
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_sprt
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/hyper flak cannon"].sprite;
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_type
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_type() {
return 2;
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_auto
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_load
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_load() {
return 16;
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_cost
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_swap
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_swap() {
return sndSwapShotgun;
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_area
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_area() {
return 14;
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_text
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_text() {
return "SUDDEN IMPACT";
;
}

// IGotGunz/Hyper Flak Cannon.wep.gml::weapon_fire
function hm_IGotGunz_Hyper_Flak_Cannon_wep_gml_weapon_fire() {
scrHMSoundPlay(sndFlakCannon);
;
scrHMWeaponPost(4, 8, (- 8));
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, FlakBullet)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + random_range((- 6), 6));
;
image_angle = direction;
;
tries = 2300;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
{ var __hm_with7 = scrHMInstances(FlakBullet), __hm_break9=false;
for (var __hm_index8=0; __hm_index8<array_length(__hm_with7); ++__hm_index8) {
if(instance_exists(__hm_with7[__hm_index8])) with (__hm_with7[__hm_index8]) {
if (scrHMVariableExists(id, "tries")) {
{
while ((instance_exists(id) && (tries > 0))) {
tries -= 1;
;
x += lengthdir_x(4, direction);
;
y += lengthdir_y(4, direction);
;
if ((random(4) < 1)) {
instance_create(x, y, Smoke);
}
if (place_meeting(x, y, hitme)) {
{ var __hm_with10 = scrHMInstances(hitme), __hm_break12=false;
for (var __hm_index11=0; __hm_index11<array_length(__hm_with10); ++__hm_index11) {
if(instance_exists(__hm_with10[__hm_index11])) with (__hm_with10[__hm_index11]) {
{
if ((place_meeting(x, y, (scrHMOther(other))) && (team != (scrHMOther(other)).team))) {
{
var __hm_other13=scrHMOther(other);
scrHMIGotGunzProjectileHit121(id, __hm_other13.damage, (__hm_other13.knockback_speed / timescale), __hm_other13.direction);
;
if (scrHMVariableExists(id, "lasthit")) {
var __hm_other14=scrHMOther(other);
lasthit = __hm_other14.hitid;
}
var __hm_other15=scrHMOther(other);
__hm_other15.tries = 0;
;
}
}
}
}
if(__hm_break12) break;
}}
}
if (place_meeting(x, y, Wall)) {
tries = 0;
}
}
if (instance_exists(id)) {
instance_destroy();
}
exit;
;
}
}
}
if(__hm_break9) break;
}}
}

// IGotGunz/Hyper Wrench.wep.gml::__load
function hm_IGotGunz_Hyper_Wrench_wep_gml___load() {

}

// IGotGunz/Hyper Wrench.wep.gml::init
function hm_IGotGunz_Hyper_Wrench_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/hyper wrench"].sprite = sprWrench;
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_name
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_name() {
return "HYPER WRENCH";
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_sprt
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/hyper wrench"].sprite;
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_type
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_auto
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_melee
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_melee() {
return true;
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_load
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_load() {
return 11;
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_cost
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_swap
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_swap() {
return sndSwapHammer;
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_area
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_area() {
return 10;
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_text
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_text() {
return "DYSTOPIA";
;
}

// IGotGunz/Hyper Wrench.wep.gml::weapon_fire
function hm_IGotGunz_Hyper_Wrench_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndWrench, 1.3, 1);
;
scrHMWeaponPost(0, 4, 12);
;
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x((scrHMGetSkill(13) * 12), gunangle)), (y + lengthdir_y((scrHMGetSkill(13) * 12), gunangle)), Slash)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 1), 1) * __hm_other4.accuracy));
;
speed = ((2 * (scrHMGetSkill(13) + 2))) * timescale;
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 12;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
wepangle = (- wepangle);
;
scrHMMotionAdd(gunangle, 3.5);
;
}

// IGotGunz/Knife Gun.wep.gml::__load
function hm_IGotGunz_Knife_Gun_wep_gml___load() {

}

// IGotGunz/Knife Gun.wep.gml::init
function hm_IGotGunz_Knife_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/knife gun"].sprite = scrHMIGotGunzSpriteWeapon121("KnifeGun.png", 1, 4);
;
global.hm_module_vars[$ "weapon:igotgunz/knife gun"].sprshank = scrHMIGotGunzSprite121("KnifeShank.png", 4, 16, 8);
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_name
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_name() {
return "KNIFE GUN";
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/knife gun"].sprite;
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_type
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_melee
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_auto
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_load
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_load() {
return 6;
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_cost
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_swap
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_swap() {
return sndSwapMotorized;
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_area
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_area() {
return 10;
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_text
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_text() {
return "CUTTING EDGE";
;
}

// IGotGunz/Knife Gun.wep.gml::weapon_fire
function hm_IGotGunz_Knife_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(4, (- 4), 4);
;
scrHMSoundPlay(sndPistol);
;
scrHMSoundPlay(sndScrewdriver);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Shank)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (18) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 6), 6) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/knife gun"].sprshank;
;
canfix = 0;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Lightning Axe.wep.gml::__load
function hm_IGotGunz_Lightning_Axe_wep_gml___load() {

}

// IGotGunz/Lightning Axe.wep.gml::init
function hm_IGotGunz_Lightning_Axe_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/lightning axe"].sprite = scrHMIGotGunzSpriteWeapon121("LightningAxe.png", 5, 9);
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_name
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_name() {
return "LIGHTNING AXE";
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_sprt
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/lightning axe"].sprite;
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_type
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_auto
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_melee
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_melee() {
return true;
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_load
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_load() {
return 27;
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_cost
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_swap
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_swap() {
return sndSwapHammer;
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_area
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_area() {
return 15;
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_gold
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_gold() {
return 0;
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_text
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_text() {
return "BIG SHOCK";
;
}

// IGotGunz/Lightning Axe.wep.gml::weapon_fire
function hm_IGotGunz_Lightning_Axe_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndLightningHammer, 0.6, 1);
;
scrHMWeaponPost(0, 4, 12);
;
for (i = (- 90); (i <= 90); i += 45) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), (y + lengthdir_y((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), LightningSlash)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
speed = ((2 * (scrHMGetSkill(13) + 2))) * timescale;
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 7;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}
wepangle = (- wepangle);
;
scrHMMotionAdd(gunangle, 3.5);
;
}

// IGotGunz/Machine Pistol.wep.gml::__load
function hm_IGotGunz_Machine_Pistol_wep_gml___load() {

}

// IGotGunz/Machine Pistol.wep.gml::init
function hm_IGotGunz_Machine_Pistol_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/machine pistol"].sprite = scrHMIGotGunzSpriteWeapon121("MachinePistol.png", 5, 9);
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_name
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_name() {
return "MACHINE PISTOL";
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_sprt
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/machine pistol"].sprite;
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_type
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_auto
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_load
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_load() {
return 6;
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_cost
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_swap
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_area
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_area() {
return 2;
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_text
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_text() {
return "BRRT BRRT BRRT";
;
}

// IGotGunz/Machine Pistol.wep.gml::weapon_fire
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Machine_Pistol_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 7, []);
}
function hm_IGotGunz_Machine_Pistol_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Machine_Pistol_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Machine Pistol.wep.gml:33
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Machine Pistol.wep.gml:52
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Machine Pistol.wep.gml:52
_hm.wait_ticks=max(0,2); _hm.pc=3; return;
break;
case 5: // IGotGunz/Machine Pistol.wep.gml:37
{
scrHMWeaponPost(4, (- 4), 6);
;
scrHMSoundPlay(sndMachinegun);
;
{ var __hm_with2 = scrHMInstances(instance_create(x, y, Shell)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
var __hm_other5=scrHMOther(other);
scrHMMotionAdd(((__hm_other5.gunangle + (__hm_other5.right * 90)) + random_range((- 40), 40)), random_range(2, 4));
;
}
}
if(__hm_break4) break;
}}
{ var __hm_with6 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break8=false;
for (var __hm_index7=0; __hm_index7<array_length(__hm_with6); ++__hm_index7) {
if(instance_exists(__hm_with6[__hm_index7])) with (__hm_with6[__hm_index7]) {
{
var __hm_other9=scrHMOther(other);
direction = (__hm_other9.gunangle + (random_range((- 5), 5) * __hm_other9.accuracy));
;
image_angle = direction;
;
speed = (16) * timescale;
;
damage = 3;
;
var __hm_other10=scrHMOther(other);
team = __hm_other10.team;
;
var __hm_other11=scrHMOther(other);
creator = __hm_other11;
;
}
}
if(__hm_break8) break;
}}
}
_hm.pc=4;
break;
case 6: // IGotGunz/Machine Pistol.wep.gml:35
_hm.pc = (instance_exists(_hm.scope)) ? 5 : 2;
break;
case 1: // IGotGunz/Machine Pistol.wep.gml:33
_hm.pc=(_hm.vars.__hm_repeat1>0)?6:0;
break;
case 7: // IGotGunz/Machine Pistol.wep.gml:33
_hm.vars.__hm_repeat1=round(2); _hm.pc=1;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Manic Cracker.wep.gml::__load
function hm_IGotGunz_Manic_Cracker_wep_gml___load() {

}

// IGotGunz/Manic Cracker.wep.gml::init
function hm_IGotGunz_Manic_Cracker_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/manic cracker"].sprite = scrHMIGotGunzSpriteWeapon121("Manic Cracker.png", 4, 5);
;
global.hm_module_vars[$ "weapon:igotgunz/manic cracker"].sprbullet = scrHMIGotGunzSprite121("CrackerBullet.png", 2, 8, 8);
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_name
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_name() {
return "MANIC CRACKER";
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_sprt
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/manic cracker"].sprite;
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_type
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_auto
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_load
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_load() {
return 4;
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_cost
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_cost() {
return 5;
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_swap
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_area
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_area() {
return 12;
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_text
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_text() {
return "INDEPENDENCE";
;
}

// IGotGunz/Manic Cracker.wep.gml::weapon_fire
function hm_IGotGunz_Manic_Cracker_wep_gml_weapon_fire() {
scrHMMotionAdd(gunangle, (- 2));
scrHMWeaponPost(8, (- 8), 12);
;
scrHMSoundPitchVolume(sndFlakCannon, 1.5, 1);
;
for (i = (- 10); (i <= 10); i += 20) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (10) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.gunangle + __hm_other4.i) + (random_range((- 18), 18) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/manic cracker"].sprbullet;
;
mask_index = mskFlakBullet;
;
damage = 6;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_hit = scrHMScriptRef(hm_IGotGunz_Manic_Cracker_wep_gml_crackhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Manic_Cracker_wep_gml_crackwall);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Manic_Cracker_wep_gml_crackdraw);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Manic_Cracker_wep_gml_crackdest);
;
on_step = scrHMScriptRef(hm_IGotGunz_Manic_Cracker_wep_gml_crackstep);
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Manic Cracker.wep.gml::crackdraw
function hm_IGotGunz_Manic_Cracker_wep_gml_crackdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, 1, 1, image_angle, c_white, 1);
;
}

// IGotGunz/Manic Cracker.wep.gml::crackstep
function hm_IGotGunz_Manic_Cracker_wep_gml_crackstep() {
if ((irandom(3) == 1)) {
instance_create(x, y, Smoke);
}
}

// IGotGunz/Manic Cracker.wep.gml::crackhit
function hm_IGotGunz_Manic_Cracker_wep_gml_crackhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Manic Cracker.wep.gml::crackwall
function hm_IGotGunz_Manic_Cracker_wep_gml_crackwall() {
instance_destroy();
;
}

// IGotGunz/Manic Cracker.wep.gml::crackdest
function hm_IGotGunz_Manic_Cracker_wep_gml_crackdest() {
scrHMSoundPitchVolume(sndFlakExplode, 2, 1);
;
for (i = 0; (i <= 240); i += 80) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.direction + __hm_other4.i) + random_range((- 30), 30));
;
image_angle = direction;
;
speed = (12) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Mega Flak Cannon.wep.gml::__load
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml___load() {

}

// IGotGunz/Mega Flak Cannon.wep.gml::init
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/mega flak cannon"].sprite = scrHMIGotGunzSpriteWeapon121("MegaFlakCannon.png", 5, 6);
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_name
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_name() {
return "MEGA FLAK CANNON";
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_sprt
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/mega flak cannon"].sprite;
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_type
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_type() {
return 2;
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_auto
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_melee
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_melee() {
return false;
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_load
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_load() {
return 120;
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_cost
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_cost() {
return 24;
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_swap
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_swap() {
return sndSwapShotgun;
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_area
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_area() {
return 15;
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_gold
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_gold() {
return false;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_text
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_text() {
return "THE BIG ONE";
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::weapon_fire
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndSuperFlakCannon, 0.5, 2);
;
scrHMWeaponPost(8, (- 8), 16);
;
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(10, gunangle)), (y + lengthdir_y(10, gunangle)), CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = sprSuperFlakBullet;
;
image_xscale = 2;
;
image_yscale = image_xscale;
;
mask_index = mskFlakBullet;
;
speed = (8) * timescale;
;
friction = (0.25) * (timescale * timescale);
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 12), 12) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
hitid = [sprite_index, "MEGA FLAK BULLET"];
;
damage = 86;
;
knockback_speed = (12) * timescale;
;
typ = 1;
;
on_wall = scrHMScriptRef(hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakwall);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakhit);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakdestroy);
;
on_step = scrHMScriptRef(hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakstep);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakdraw);
;
}
}
if(__hm_break3) break;
}}
scrHMMotionAdd(gunangle, (- 8));
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::mflakstep
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakstep() {
repeat (3) {
instance_create((x + random_range((- 4), 4)), (y + random_range((- 4), 4)), Smoke);
;
}
if (((speed / timescale) <= 0)) {
instance_destroy();
}
}

// IGotGunz/Mega Flak Cannon.wep.gml::mflakwall
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakwall() {
instance_destroy();
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::mflakhit
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Mega Flak Cannon.wep.gml::mflakdestroy
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakdestroy() {
scrHMSoundPitchVolume(sndSuperFlakExplode, 0.5, 2);
;
for (i = 0; (i < 360); i += 72) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, SuperFlakBullet)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
var __hm_other5=scrHMOther(other);
creator = __hm_other5.creator;
;
var __hm_other6=scrHMOther(other);
direction = ((__hm_other6.direction + __hm_other6.i) + random_range((- 15), 15));
;
speed = (10) * timescale;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Mega Flak Cannon.wep.gml::mflakdraw
function hm_IGotGunz_Mega_Flak_Cannon_wep_gml_mflakdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::__load
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml___load() {

}

// IGotGunz/Mega Plasma Cannon.wep.gml::init
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/mega plasma cannon"].sprite = scrHMIGotGunzSpriteWeapon121("YaddyMegaPlasmaCannon.png", 8, 10);
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_name
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_name() {
return "MEGA PLASMA CANNON";
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_sprt
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/mega plasma cannon"].sprite;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_type
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_auto
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_melee
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_melee() {
return false;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_load
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_load() {
return 240;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_cost
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_cost() {
return 72;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_swap
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_area
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_area() {
return 32;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_gold
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_gold() {
return false;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_text
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_text() {
return "THE PINACLE OF SILLINESS";
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::weapon_fire
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 7, []);
}
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Mega Plasma Cannon.wep.gml:62
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Mega Plasma Cannon.wep.gml:65
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Mega Plasma Cannon.wep.gml:65
_hm.wait_ticks=max(0,1); _hm.pc=3; return;
break;
case 5: // IGotGunz/Mega Plasma Cannon.wep.gml:64
{
if (instance_exists(id)) {
scrHMMotionAdd(gunangle, (- 8));
}
}
_hm.pc=4;
break;
case 1: // IGotGunz/Mega Plasma Cannon.wep.gml:62
_hm.pc=(_hm.vars.__hm_repeat1>0)?5:0;
break;
case 6: // IGotGunz/Mega Plasma Cannon.wep.gml:62
_hm.vars.__hm_repeat1=round(4); _hm.pc=1;
break;
case 7: // IGotGunz/Mega Plasma Cannon.wep.gml:38
{
scrHMSoundPitchVolume(sndPlasmaHugeUpg, 0.5, 2);
;
scrHMWeaponPost(8, (- 8), 16);
;
{ var __hm_with2 = scrHMInstances(instance_create((x + lengthdir_x(10, gunangle)), (y + lengthdir_y(10, gunangle)), CustomProjectile)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
sprite_index = sprPlasmaBallHuge;
;
image_xscale = 2;
;
image_yscale = image_xscale;
;
mask_index = mskPlasma;
;
speed = (3) * timescale;
;
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 3), 3) * __hm_other5.accuracy));
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
hitid = [sprite_index, "MEGA PLASMA BALL"];
;
typ = 1;
;
damage = (128 + (scrHMGetSkill(17) * 60));
;
knockback_speed = (22) * timescale;
;
on_wall = scrHMScriptRef(hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplaswall);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplashit);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplasdestroy);
;
on_step = scrHMScriptRef(hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplasstep);
;
on_anim = scrHMScriptRef(hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplasanim);
;
on_draw = scrHMScriptRef(hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplasdraw);
;
}
}
if(__hm_break4) break;
}}
}
_hm.pc=6;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Mega Plasma Cannon.wep.gml::mplasanim
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplasanim() {
image_speed = (0) * timescale;
;
image_index = 1;
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::mplasstep
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplasstep() {
repeat (4) {
instance_create(((x + lengthdir_x((- 32), direction)) + random_range((- 16), 16)), ((y + lengthdir_y((- 32), direction)) + random_range((- 16), 16)), PlasmaTrail);
;
}
}

// IGotGunz/Mega Plasma Cannon.wep.gml::mplaswall
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplaswall() {
instance_destroy();
;
}

// IGotGunz/Mega Plasma Cannon.wep.gml::mplashit
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplashit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
if (((scrHMOther(other)).hp > 10)) {
instance_destroy();
}
}

// IGotGunz/Mega Plasma Cannon.wep.gml::mplasdestroy
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplasdestroy() {
for (i = 0; (i < 360); i += 60) {
instance_create((x + lengthdir_x(25, i)), (y + lengthdir_y(25, i)), PortalClear);
;
}
scrHMSoundPitchVolume(sndPlasmaBigExplodeUpg, 0.5, 2);
;
for (i = 0; (i < 360); i += 90) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, PlasmaHuge)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
var __hm_other5=scrHMOther(other);
creator = __hm_other5.creator;
;
var __hm_other6=scrHMOther(other);
direction = ((__hm_other6.direction + __hm_other6.i) + random_range((- 15), 15));
;
image_angle = direction;
;
speed = (6) * timescale;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Mega Plasma Cannon.wep.gml::mplasdraw
function hm_IGotGunz_Mega_Plasma_Cannon_wep_gml_mplasdraw() {
gpu_set_blendmode(bm_add);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, (image_xscale * 2), (image_yscale * 2), image_angle, image_blend, (image_alpha * 0.1));
;
gpu_set_blendmode(bm_normal);
;
scrHMDrawSpriteExt(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::__load
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml___load() {

}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::init
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden flame shotgun"].sprite = scrHMIGotGunzSpriteWeapon121("sprGoldenFlameShotgun.png", 4, 4);
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_name
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_name() {
return "GOLDEN FLAME SHOTGUN";
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_sprt
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden flame shotgun"].sprite;
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_type
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_type() {
return 2;
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_auto
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_load
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_load() {
return 20;
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_cost
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_swap
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapShotgun;
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_area
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_area() {
return 17;
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_gold
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_gold() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_text
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_text() {
return "MOLTEN @yGOLD";
;
}

// IGotGunz/MoreGold/Golden Flame Shotgun.wep.gml::weapon_fire
function hm_IGotGunz_MoreGold_Golden_Flame_Shotgun_wep_gml_weapon_fire() {
scrHMSoundPlay(sndShotgun);
;
scrHMWeaponPost(4, (- 6), 8);
;
repeat (7) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, FlameShell)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
scrHMMotionAdd((__hm_other4.gunangle + (random_range((- 14), 14) * __hm_other4.accuracy)), random_range(12, 18));
;
image_angle = direction;
;
hitid = [sprite_index, "FLAME SHELL"];
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::__load
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml___load() {

}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::init
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden flare gun"].sprite = scrHMIGotGunzSpriteWeapon121("sprGoldenFlareGun.png", 3, 4);
;
global.hm_module_vars[$ "weapon:igotgunz/golden flare gun"].sprgoldflare = scrHMIGotGunzSprite121("sprGoldenFlare.png", 2, 2, 2);
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_name
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_name() {
return "GOLDEN FLARE GUN";
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_sprt
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden flare gun"].sprite;
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_type
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_type() {
return 4;
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_auto
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_load
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_load() {
return 20;
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_cost
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_swap
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapFlame;
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_area
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_area() {
return 17;
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_gold
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_gold() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_text
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_text() {
return "BLINDING @yBEACON";
;
}

// IGotGunz/MoreGold/Golden Flare Gun.wep.gml::weapon_fire
function hm_IGotGunz_MoreGold_Golden_Flare_Gun_wep_gml_weapon_fire() {
scrHMSoundPlay(sndFlare);
;
scrHMWeaponPost(6, (- 8), 4);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Flare)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
scrHMMotionAdd((__hm_other4.gunangle + (random_range((- 4), 4) * __hm_other4.accuracy)), 9);
;
image_angle = direction;
;
hitid = [sprite_index, "FLARE"];
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/golden flare gun"].sprgoldflare;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::__load
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml___load() {

}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::init
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden lightning pistol"].sprite = scrHMIGotGunzSpriteWeapon121("sprGoldenLightningPistol.png", (- 1), 4);
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_name
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_name() {
return "GOLDEN LIGHTNING PISTOL";
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_sprt
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden lightning pistol"].sprite;
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_type
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_auto
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_load
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_load() {
return 11;
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_cost
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_swap
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapEnergy;
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_area
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_area() {
return 17;
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_gold
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_gold() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_text
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_text() {
return "@y50,000 UNSTOPPABLE WATTS";
;
}

// IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml::weapon_fire
function hm_IGotGunz_MoreGold_Golden_Lightning_Pistol_wep_gml_weapon_fire() {
if (scrHMGetSkill(17)) {
scrHMSoundPitch(sndLightningPistolUpg, random_range(0.85, 1.15));
} else {
scrHMSoundPitch(sndLightningPistol, random_range(0.85, 1.15));
}
;
scrHMWeaponPost(4, (- 4), 4);
;
scrLightningCreate(x, y, gunangle + random_range(-20, 20) * accuracy, 16);
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::__load
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml___load() {

}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::init
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden pop gun"].sprite = scrHMIGotGunzSpriteWeapon121("sprGoldenPopGun.png", 6, 3);
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_name
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_name() {
return "GOLDEN POP GUN";
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_sprt
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden pop gun"].sprite;
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_type
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_auto
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_load
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_load() {
return 2;
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_cost
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_swap
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapMachinegun;
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_area
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_area() {
return 17;
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_gold
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_gold() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_text
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_text() {
return "@yABSOLUTELY BAFFLING";
;
}

// IGotGunz/MoreGold/Golden Pop Gun.wep.gml::weapon_fire
function hm_IGotGunz_MoreGold_Golden_Pop_Gun_wep_gml_weapon_fire() {
scrHMSoundPlay(sndPopgun);
;
scrHMWeaponPost(2, (- 3), 4);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Shell)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
scrHMMotionAdd(((__hm_other4.gunangle + (__hm_other4.right * 100)) + random_range((- 25), 25)), (3 + random(2)));
;
}
}
if(__hm_break3) break;
}}
{ var __hm_with5 = scrHMInstances(instance_create(x, y, Bullet2)), __hm_break7=false;
for (var __hm_index6=0; __hm_index6<array_length(__hm_with5); ++__hm_index6) {
if(instance_exists(__hm_with5[__hm_index6])) with (__hm_with5[__hm_index6]) {
{
var __hm_other8=scrHMOther(other);
scrHMMotionAdd((__hm_other8.gunangle + (random_range((- 4), 4) * __hm_other8.accuracy)), 18);
;
image_angle = direction;
;
hitid = [sprite_index, "SHELL"];
;
var __hm_other9=scrHMOther(other);
team = __hm_other9.team;
;
var __hm_other10=scrHMOther(other);
creator = __hm_other10;
;
}
}
if(__hm_break7) break;
}}
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::__load
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml___load() {

}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::init
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden seeker pistol"].sprite = scrHMIGotGunzSpriteWeapon121("sprGoldenSeekerPistol.png", 2, 2);
;
global.hm_module_vars[$ "weapon:igotgunz/golden seeker pistol"].sprgoldseeker = scrHMIGotGunzSprite121("sprGoldenSeeker.png", 2, 2, 8);
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_name
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_name() {
return "GOLDEN SEEKER PISTOL";
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_sprt
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden seeker pistol"].sprite;
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_type
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_type() {
return 3;
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_auto
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_load
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_load() {
return 13;
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_cost
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_swap
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapBow;
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_area
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_area() {
return 17;
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_gold
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_gold() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_text
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_text() {
return "@ySEE THEM COMING";
;
}

// IGotGunz/MoreGold/Golden Seeker Pistol.wep.gml::weapon_fire
function hm_IGotGunz_MoreGold_Golden_Seeker_Pistol_wep_gml_weapon_fire() {
scrHMSoundPlay(sndSeekerPistol);
;
scrHMWeaponPost(6, (- 12), 6);
;
repeat (2) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Seeker)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
scrHMMotionAdd((__hm_other4.gunangle + (random_range((- 10), 10) * __hm_other4.accuracy)), 5);
;
image_angle = direction;
;
hitid = [sprite_index, "Golden Seeker"];
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/golden seeker pistol"].sprgoldseeker;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::__load
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml___load() {

}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::init
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/golden shovel"].sprite = scrHMIGotGunzSpriteWeapon121("sprGoldenShovel.png", 9, 6);
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_name
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_name() {
return "GOLDEN SHOVEL";
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_sprt
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/golden shovel"].sprite;
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_type
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_auto
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_melee
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_melee() {
return true;
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_load
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_load() {
return 30;
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_cost
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_swap
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_swap() {
scrHMSoundPlay(sndSwapGold);
;
return sndSwapHammer;
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_area
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_area() {
return 17;
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_gold
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_gold() {
return 1;
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_text
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_text() {
return "@yGOLD @sDIGGER";
;
}

// IGotGunz/MoreGold/Golden Shovel.wep.gml::weapon_fire
function hm_IGotGunz_MoreGold_Golden_Shovel_wep_gml_weapon_fire() {
scrHMSoundPlay(sndShovel);
;
scrHMWeaponPost(0, 4, 12);
;
for (i = (- 60); (i <= 60); i += 60) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), (y + lengthdir_y((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), Slash)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
speed = ((2 * (scrHMGetSkill(13) + 2))) * timescale;
;
sprite_index = sprHeavySlash;
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 16;
;
}
}
if(__hm_break3) break;
}}
}
wepangle = (- wepangle);
;
scrHMMotionAdd(gunangle, 3.5);
;
}

// IGotGunz/Nail Gun.wep.gml::__load
function hm_IGotGunz_Nail_Gun_wep_gml___load() {

}

// IGotGunz/Nail Gun.wep.gml::init
function hm_IGotGunz_Nail_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/nail gun"].sprite = scrHMIGotGunzSpriteWeapon121("NailGun.png", 0, 3);
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_name
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_name() {
return "NAIL GUN";
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/nail gun"].sprite;
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_type
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_type() {
return 3;
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_auto
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_load
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_load() {
return 7;
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_cost
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_swap
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_swap() {
return sndSwapBow;
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_area
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_area() {
return 9;
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_text
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_text() {
return "WHEN ALL YOU HAVE IS A NAIL";
;
}

// IGotGunz/Nail Gun.wep.gml::weapon_fire
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_fire() {
var _args = [];
for(var _i=0;_i<argument_count;++_i) array_push(_args, argument[_i]);
return scrHMTaskStart(hm_IGotGunz_Nail_Gun_wep_gml_weapon_fire_resume, id, scrHMOther(other), _args, 6, []);
}
function hm_IGotGunz_Nail_Gun_wep_gml_weapon_fire_resume(_hm) {
var _budget=0;
while(!_hm.done) {
assert(++_budget<100000,"Hardmode runaway continuation: hm_IGotGunz_Nail_Gun_wep_gml_weapon_fire");
if (!instance_exists(_hm.scope)) { if(array_length(_hm.with_stack)>_hm.with_floor) {scrHMTaskWithNext(_hm); continue;} _hm.done=true; return; }
with (_hm.scope) { switch (_hm.pc) {
case 0: _hm.done=true; return;
case 2: // IGotGunz/Nail Gun.wep.gml:33
_hm.vars.__hm_repeat1--; _hm.pc=1;
break;
case 3: // IGotGunz/Nail Gun.wep.gml:48
{
;
}
_hm.pc=2;
break;
case 4: // IGotGunz/Nail Gun.wep.gml:48
_hm.wait_ticks=max(0,1); _hm.pc=3; return;
break;
case 5: // IGotGunz/Nail Gun.wep.gml:35
{
if (instance_exists(id)) {
{
scrHMWeaponPost(2, (- 5), 5);
;
scrHMSoundPlay(sndSplinterPistol);
;
{ var __hm_with2 = scrHMInstances(instance_create(x, y, Splinter)), __hm_break4=false;
for (var __hm_index3=0; __hm_index3<array_length(__hm_with2); ++__hm_index3) {
if(instance_exists(__hm_with2[__hm_index3])) with (__hm_with2[__hm_index3]) {
{
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range(4, (- 4)) * __hm_other5.accuracy));
;
speed = (12) * timescale;
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
}
}
if(__hm_break4) break;
}}
}
}
}
_hm.pc=4;
break;
case 1: // IGotGunz/Nail Gun.wep.gml:33
_hm.pc=(_hm.vars.__hm_repeat1>0)?5:0;
break;
case 6: // IGotGunz/Nail Gun.wep.gml:33
_hm.vars.__hm_repeat1=round(5); _hm.pc=1;
break;
default: throw "Hardmode invalid continuation PC";
}}
}
}


// IGotGunz/Pickaxe.wep.gml::__load
function hm_IGotGunz_Pickaxe_wep_gml___load() {

}

// IGotGunz/Pickaxe.wep.gml::init
function hm_IGotGunz_Pickaxe_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/pickaxe"].sprite = scrHMIGotGunzSpriteWeapon121("Pickaxe.png", 5, 9);
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_name
function hm_IGotGunz_Pickaxe_wep_gml_weapon_name() {
return "PICKAXE";
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_sprt
function hm_IGotGunz_Pickaxe_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/pickaxe"].sprite;
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_type
function hm_IGotGunz_Pickaxe_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_auto
function hm_IGotGunz_Pickaxe_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_melee
function hm_IGotGunz_Pickaxe_wep_gml_weapon_melee() {
return true;
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_load
function hm_IGotGunz_Pickaxe_wep_gml_weapon_load() {
return 32;
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_cost
function hm_IGotGunz_Pickaxe_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_swap
function hm_IGotGunz_Pickaxe_wep_gml_weapon_swap() {
return sndSwapHammer;
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_area
function hm_IGotGunz_Pickaxe_wep_gml_weapon_area() {
return 5;
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_gold
function hm_IGotGunz_Pickaxe_wep_gml_weapon_gold() {
return 0;
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_text
function hm_IGotGunz_Pickaxe_wep_gml_weapon_text() {
return "NO ORE IN SIGHT";
;
}

// IGotGunz/Pickaxe.wep.gml::weapon_fire
function hm_IGotGunz_Pickaxe_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndShovel, 0.6, 1);
;
scrHMWeaponPost(0, 4, 12);
;
for (i = (- 25); (i <= 25); i += 50) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), (y + lengthdir_y((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), Slash)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
speed = ((2 * (scrHMGetSkill(13) + 2))) * timescale;
;
sprite_index = sprHeavySlash;
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 10;
;
breaker = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}
wepangle = (- wepangle);
;
scrHMMotionAdd(gunangle, 3.5);
;
}

// IGotGunz/Pickaxe.wep.gml::step
function hm_IGotGunz_Pickaxe_wep_gml_step() {
{ var __hm_with1 = scrHMInstances(Slash), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
if ((scrHMVariableExists(id, "breaker") && (walled == 1))) {
{
walled = 0;
;
{ var __hm_with4 = scrHMInstances(Wall), __hm_break6=false;
for (var __hm_index5=0; __hm_index5<array_length(__hm_with4); ++__hm_index5) {
if(instance_exists(__hm_with4[__hm_index5])) with (__hm_with4[__hm_index5]) {
{
if (place_meeting(x, y, (scrHMOther(other)))) {
{
instance_create(x, y, FloorExplo);
;
instance_destroy();
;
}
}
}
}
if(__hm_break6) break;
}}
}
}
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Plasma Launcher.wep.gml::__load
function hm_IGotGunz_Plasma_Launcher_wep_gml___load() {

}

// IGotGunz/Plasma Launcher.wep.gml::init
function hm_IGotGunz_Plasma_Launcher_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/plasma launcher"].sprite = scrHMIGotGunzSpriteWeapon121("PlasmaLauncher.png", 4, 6);
;
global.hm_module_vars[$ "weapon:igotgunz/plasma launcher"].sprnade = scrHMIGotGunzSprite121("PlasmaGrenade.png", 1, 3, 3);
;
global.hm_module_vars[$ "weapon:igotgunz/plasma launcher"].sprblink = scrHMIGotGunzSprite121("PlasmaGrenadeBlink.png", 2, 3, 3);
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_name
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_name() {
return "PLASMA LAUNCHER";
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_sprt
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/plasma launcher"].sprite;
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_type
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_melee
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_auto
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_load
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_load() {
return 12;
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_cost
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_swap
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_area
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_area() {
return 6;
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_text
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_text() {
return "ENERGIZED";
;
}

// IGotGunz/Plasma Launcher.wep.gml::weapon_fire
function hm_IGotGunz_Plasma_Launcher_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 5), 8);
;
scrHMSoundPitchVolume(sndGrenade, 0.8, 1);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 4), 4) * __hm_other4.accuracy));
;
speed = (12) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
damage = 18;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/plasma launcher"].sprnade;
;
on_step = scrHMScriptRef(hm_IGotGunz_Plasma_Launcher_wep_gml_plnadestep);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Plasma_Launcher_wep_gml_plnadehit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Plasma_Launcher_wep_gml_plnadewall);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Plasma_Launcher_wep_gml_plnadedestroy);
;
pndtimer = 60;
;
friction = (0.5) * (timescale * timescale);
;
image_speed = (0.4) * timescale;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Plasma Launcher.wep.gml::plnadestep
function hm_IGotGunz_Plasma_Launcher_wep_gml_plnadestep() {
image_angle = direction;
;
pndtimer -= 1;
;
if ((pndtimer < 11)) {
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/plasma launcher"].sprblink;
}
if ((pndtimer < 1)) {
instance_destroy();
}
}

// IGotGunz/Plasma Launcher.wep.gml::plnadehit
function hm_IGotGunz_Plasma_Launcher_wep_gml_plnadehit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Plasma Launcher.wep.gml::plnadewall
function hm_IGotGunz_Plasma_Launcher_wep_gml_plnadewall() {
scrHMSoundPitchVolume(sndGrenadeHitWall, 0.8, 1);
;
instance_create(x, y, Dust);
;
move_bounce_solid(true);
;
speed -= (4) * timescale;
;
if (((speed / timescale) < 0)) {
speed = (0) * timescale;
}
}

// IGotGunz/Plasma Launcher.wep.gml::plnadedestroy
function hm_IGotGunz_Plasma_Launcher_wep_gml_plnadedestroy() {
scrHMSoundPlay(sndPlasmaHit);
;
for (i = 0; (i < 360); i += 120) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(16, (direction + i))), (y + lengthdir_y(16, (direction + i))), PlasmaImpact)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
if (scrHMGetSkill(17)) {
damage += 10;
}
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Saw Off Shotgun.wep.gml::__load
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml___load() {

}

// IGotGunz/Saw Off Shotgun.wep.gml::init
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/saw off shotgun"].sprite = sprSuperDiscGun;
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_name
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_name() {
return "SAW-OFF SHOTGUN";
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_sprt
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/saw off shotgun"].sprite;
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_type
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_type() {
return 3;
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_auto
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_load
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_load() {
return 57;
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_cost
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_cost() {
return 12;
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_swap
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_swap() {
return sndSwapBow;
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_area
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_area() {
return (- 1);
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_text
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_text() {
return "SAW 17";
;
}

// IGotGunz/Saw Off Shotgun.wep.gml::weapon_fire
function hm_IGotGunz_Saw_Off_Shotgun_wep_gml_weapon_fire() {
scrHMWeaponPost(8, (- 8), 10);
;
scrHMSoundPitchVolume(sndSuperDiscGun, 0.7, 1);
;
scrHMSoundPlay(sndDoubleShotgun);
;
repeat (17) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(16, gunangle)), (y + lengthdir_y(16, gunangle)), Disc)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 30), 30) * __hm_other4.accuracy));
;
image_angle = direction;
;
speed = (random_range(3, 6)) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Smart Crossbow.wep.gml::__load
function hm_IGotGunz_Smart_Crossbow_wep_gml___load() {

}

// IGotGunz/Smart Crossbow.wep.gml::init
function hm_IGotGunz_Smart_Crossbow_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/smart crossbow"].sprite = scrHMIGotGunzSpriteWeapon121("SmartCrossbow.png", 2, 4);
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_name
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_name() {
return "SMART CROSSBOW";
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_sprt
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/smart crossbow"].sprite;
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_type
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_type() {
return 3;
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_melee
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_auto
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_load
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_load() {
return 12;
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_cost
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_swap
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_swap() {
return sndSwapBow;
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_area
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_area() {
return 10;
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_text
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_text() {
return "CAN'T MISS";
;
}

// IGotGunz/Smart Crossbow.wep.gml::weapon_fire
function hm_IGotGunz_Smart_Crossbow_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 6);
;
scrHMSoundPlay(sndCrossbow);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Bolt)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var _hml_mx = mouse_x[(scrHMOther(other)).index];
;
var _hml_my = mouse_y[(scrHMOther(other)).index];
;
if (instance_exists(enemy)) {
var _hml_tg = instance_nearest(_hml_mx, _hml_my, enemy);
} else {
var _hml_tg = (- 1);
}
;
speed = (24) * timescale;
;
if ((_hml_tg > (- 1))) {
var __hm_other4=scrHMOther(other);
direction = (point_direction(x, y, _hml_tg.x, _hml_tg.y) + (random_range((- 2), 2) * __hm_other4.accuracy));
} else {
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 2), 2) * __hm_other5.accuracy));
}
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
var __hm_other7=scrHMOther(other);
creator = __hm_other7;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Smart Flak Cannon.wep.gml::__load
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml___load() {

}

// IGotGunz/Smart Flak Cannon.wep.gml::init
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/smart flak cannon"].sprite = scrHMIGotGunzSpriteWeapon121("SmartFlakcannon.png", 3, 3);
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_name
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_name() {
return "SMART FLAK CANNON";
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_sprt
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/smart flak cannon"].sprite;
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_type
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_type() {
return 2;
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_auto
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_load
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_load() {
return 24;
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_cost
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_cost() {
return 2;
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_swap
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_swap() {
return sndSwapShotgun;
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_area
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_area() {
return 11;
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_text
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_text() {
return "REDUCED SPREAD";
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::weapon_fire
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_weapon_fire() {
scrHMWeaponPost(7, (- 7), 12);
;
scrHMSoundPitchVolume(sndFlakCannon, 1.3, 0.7);
;
scrHMSoundPitchVolume(sndSmartgun, 0.7, 0.7);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (10) * timescale;
;
friction = (0.6) * (timescale * timescale);
;
if (instance_exists(enemy)) {
{
var __hm_other4=scrHMOther(other);
target = instance_nearest(mouse_x[__hm_other4.index], mouse_y[__hm_other4.index], enemy);
;
var __hm_other5=scrHMOther(other);
direction = (point_direction(__hm_other5.x, __hm_other5.y, target.x, target.y) + (random_range((- 6), 6) * __hm_other5.accuracy));
;
}
} else {
{
target = (- 1);
;
var __hm_other6=scrHMOther(other);
direction = (__hm_other6.gunangle + (random_range((- 6), 6) * __hm_other6.accuracy));
;
}
}
image_angle = direction;
;
var __hm_other7=scrHMOther(other);
team = __hm_other7.team;
;
sprite_index = sprFlakBullet;
;
mask_index = mskFlakBullet;
;
damage = 8;
;
on_hit = scrHMScriptRef(hm_IGotGunz_Smart_Flak_Cannon_wep_gml_sflakhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Smart_Flak_Cannon_wep_gml_sflakwall);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Smart_Flak_Cannon_wep_gml_sflakdest);
;
on_step = scrHMScriptRef(hm_IGotGunz_Smart_Flak_Cannon_wep_gml_sflakstep);
;
typ = 1;
;
var __hm_other8=scrHMOther(other);
creator = __hm_other8;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Smart Flak Cannon.wep.gml::sflakstep
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_sflakstep() {
if ((irandom(2) == 1)) {
instance_create(x, y, Smoke);
}
if (((speed / timescale) <= 0)) {
instance_destroy();
}
}

// IGotGunz/Smart Flak Cannon.wep.gml::sflakhit
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_sflakhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::sflakwall
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_sflakwall() {
instance_destroy();
;
}

// IGotGunz/Smart Flak Cannon.wep.gml::sflakdest
function hm_IGotGunz_Smart_Flak_Cannon_wep_gml_sflakdest() {
scrHMSoundPitchVolume(sndFlakExplode, 1.5, 1);
;
if (instance_exists(enemy)) {
{
target = instance_nearest(x, y, enemy);
;
repeat (16) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Bullet2)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (point_direction(__hm_other4.x, __hm_other4.y, __hm_other4.target.x, __hm_other4.target.y) + random_range((- 30), 30));
;
speed = (random_range(12, 18)) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
image_angle = direction;
;
}
}
if(__hm_break3) break;
}}
}
}
} else {
{
repeat (16) {
{ var __hm_with6 = scrHMInstances(instance_create(x, y, Bullet2)), __hm_break8=false;
for (var __hm_index7=0; __hm_index7<array_length(__hm_with6); ++__hm_index7) {
if(instance_exists(__hm_with6[__hm_index7])) with (__hm_with6[__hm_index7]) {
{
var __hm_other9=scrHMOther(other);
direction = (__hm_other9.direction + random_range((- 30), 30));
;
speed = (random_range(12, 18)) * timescale;
;
var __hm_other10=scrHMOther(other);
team = __hm_other10.team;
;
image_angle = direction;
;
}
}
if(__hm_break8) break;
}}
}
}
}
}

// IGotGunz/Splinter Wave Gun.wep.gml::__load
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml___load() {

}

// IGotGunz/Splinter Wave Gun.wep.gml::init
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/splinter wave gun"].sprite = sprCrossbow;
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_name
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_name() {
return "SMART CROSSBOW";
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_sprt
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/splinter wave gun"].sprite;
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_type
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_type() {
return 3;
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_melee
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_melee() {
return 0;
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_auto
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_load
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_load() {
return 26;
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_cost
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_cost() {
return 1;
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_swap
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_swap() {
return sndSwapBow;
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_area
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_area() {
return 10;
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_text
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_text() {
return "CAN'T MISS";
;
}

// IGotGunz/Splinter Wave Gun.wep.gml::weapon_fire
function hm_IGotGunz_Splinter_Wave_Gun_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 6);
;
scrHMSoundPlay(sndCrossbow);
;
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Bolt)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var _hml_mx = mouse_x[(scrHMOther(other)).index];
;
var _hml_my = mouse_y[(scrHMOther(other)).index];
;
if (instance_exists(enemy)) {
var _hml_tg = instance_nearest(_hml_mx, _hml_my, enemy);
} else {
var _hml_tg = (- 1);
}
;
speed = (24) * timescale;
;
if ((_hml_tg > (- 1))) {
var __hm_other4=scrHMOther(other);
direction = (point_direction(x, y, _hml_tg.x, _hml_tg.y) + (random_range((- 2), 2) * __hm_other4.accuracy));
} else {
var __hm_other5=scrHMOther(other);
direction = (__hm_other5.gunangle + (random_range((- 2), 2) * __hm_other5.accuracy));
}
;
image_angle = direction;
;
var __hm_other6=scrHMOther(other);
team = __hm_other6.team;
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Spread Cracker.wep.gml::__load
function hm_IGotGunz_Spread_Cracker_wep_gml___load() {

}

// IGotGunz/Spread Cracker.wep.gml::init
function hm_IGotGunz_Spread_Cracker_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/spread cracker"].sprite = scrHMIGotGunzSpriteWeapon121("Spread Cracker.png", 5, 5);
;
global.hm_module_vars[$ "weapon:igotgunz/spread cracker"].sprbullet = scrHMIGotGunzSprite121("CrackerBullet.png", 2, 8, 8);
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_name
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_name() {
return "SPREAD CRACKER";
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_sprt
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/spread cracker"].sprite;
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_type
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_auto
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_load
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_load() {
return 38;
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_cost
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_cost() {
return 13;
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_swap
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_area
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_area() {
return 7;
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_text
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_text() {
return "FIREWORKS";
;
}

// IGotGunz/Spread Cracker.wep.gml::weapon_fire
function hm_IGotGunz_Spread_Cracker_wep_gml_weapon_fire() {
scrHMWeaponPost(8, (- 8), 12);
;
scrHMSoundPitchVolume(sndFlakCannon, 1.2, 1);
;
for (i = (- 30); (i <= 30); i += 15) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
speed = (10) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
sprite_index = global.hm_module_vars[$ "weapon:igotgunz/spread cracker"].sprbullet;
;
mask_index = mskFlakBullet;
;
damage = 6;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
on_hit = scrHMScriptRef(hm_IGotGunz_Spread_Cracker_wep_gml_crackhit);
;
on_wall = scrHMScriptRef(hm_IGotGunz_Spread_Cracker_wep_gml_crackwall);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Spread_Cracker_wep_gml_crackdest);
;
on_step = scrHMScriptRef(hm_IGotGunz_Spread_Cracker_wep_gml_crackstep);
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Spread Cracker.wep.gml::crackstep
function hm_IGotGunz_Spread_Cracker_wep_gml_crackstep() {
if ((irandom(3) == 1)) {
instance_create(x, y, Smoke);
}
}

// IGotGunz/Spread Cracker.wep.gml::crackhit
function hm_IGotGunz_Spread_Cracker_wep_gml_crackhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
instance_destroy();
;
}

// IGotGunz/Spread Cracker.wep.gml::crackwall
function hm_IGotGunz_Spread_Cracker_wep_gml_crackwall() {
instance_destroy();
;
}

// IGotGunz/Spread Cracker.wep.gml::crackdest
function hm_IGotGunz_Spread_Cracker_wep_gml_crackdest() {
scrHMSoundPitchVolume(sndFlakExplode, 2, 1);
;
for (i = 0; (i <= 240); i += 80) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Bullet1)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.direction + __hm_other4.i) + random_range((- 30), 30));
;
image_angle = direction;
;
speed = (12) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
}
}
if(__hm_break3) break;
}}
}
}

// IGotGunz/Super Blood Cannon.wep.gml::__load
function hm_IGotGunz_Super_Blood_Cannon_wep_gml___load() {

}

// IGotGunz/Super Blood Cannon.wep.gml::init
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/super blood cannon"].sprite = scrHMIGotGunzSpriteWeapon121("SuperBloodCannon.png", 6, 12);
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_name
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_name() {
return "SUPER BLOOD CANNON";
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_sprt
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/super blood cannon"].sprite;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_type
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_type() {
return 4;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_auto
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_auto() {
return true;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_melee
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_melee() {
return false;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_load
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_load() {
return 90;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_cost
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_swap
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_swap() {
return sndSwapExplosive;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_area
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_area() {
return 13;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_gold
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_gold() {
return false;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_text
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_text() {
return "GRUESOME";
;
}

// IGotGunz/Super Blood Cannon.wep.gml::weapon_fire
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_weapon_fire(_hml__hm_weapon) {
if ((ammo[scrHMWeaponType(_hml__hm_weapon)] < 16)) {
{
scrHMSoundPlay(sndBloodHurt);
;
scrHMIGotGunzProjectileHit121(id, 4, 0, 0);
;
lasthit = [scrHMWeaponSprite(_hml__hm_weapon), scrHMWeaponName(_hml__hm_weapon)];
;
ammo[4] += 16;
;
}
}
if ((infammo == 0)) {
ammo[scrHMWeaponType(_hml__hm_weapon)] -= 16;
}
scrHMSoundPitchVolume(sndBloodCannon, 0.5, 2);
;
scrHMWeaponPost(8, (- 8), 16);
;
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(10, gunangle)), (y + lengthdir_y(10, gunangle)), CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = sprBloodBall;
;
image_xscale = 2;
;
image_yscale = image_xscale;
;
mask_index = mskPlasma;
;
speed = (2) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
typ = 1;
;
hitid = [sprite_index, "SUPER BLOOD BALL"];
;
damage = 54;
;
knockback_speed = (22) * timescale;
;
on_wall = scrHMScriptRef(hm_IGotGunz_Super_Blood_Cannon_wep_gml_sbldwall);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Super_Blood_Cannon_wep_gml_sbldhit);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Super_Blood_Cannon_wep_gml_sblddestroy);
;
on_step = scrHMScriptRef(hm_IGotGunz_Super_Blood_Cannon_wep_gml_sbldstep);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Super Blood Cannon.wep.gml::sbldstep
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_sbldstep() {
if ((irandom(2) == 1)) {
{
{ var __hm_with1 = scrHMInstances(instance_create((x + random_range((- 4), 4)), (y + random_range((- 4), 4)), MeatExplosion)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
var __hm_other5=scrHMOther(other);
creator = __hm_other5.creator;
;
}
}
if(__hm_break3) break;
}}
}
}
if ((irandom(12) == 1)) {
{
{ var __hm_with6 = scrHMInstances(instance_create(x, y, BloodGrenade)), __hm_break8=false;
for (var __hm_index7=0; __hm_index7<array_length(__hm_with6); ++__hm_index7) {
if(instance_exists(__hm_with6[__hm_index7])) with (__hm_with6[__hm_index7]) {
{
var __hm_other9=scrHMOther(other);
team = __hm_other9.team;
;
var __hm_other10=scrHMOther(other);
creator = __hm_other10.creator;
;
direction = random(360);
;
image_angle = direction;
;
speed = (random_range(4, 12)) * timescale;
;
}
}
if(__hm_break8) break;
}}
}
}
image_angle += 10;
;
speed -= (0.01) * timescale;
;
if (((speed / timescale) <= 0)) {
instance_destroy();
}
}

// IGotGunz/Super Blood Cannon.wep.gml::sbldwall
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_sbldwall() {
instance_create(x, y, PortalClear);
;
speed -= (0.03) * timescale;
;
}

// IGotGunz/Super Blood Cannon.wep.gml::sbldhit
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_sbldhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
if (((scrHMOther(other)).hp > 0)) {
var __hm_other2=scrHMOther(other);
speed -= ((__hm_other2.hp * 0.01)) * timescale;
}
}

// IGotGunz/Super Blood Cannon.wep.gml::sblddestroy
function hm_IGotGunz_Super_Blood_Cannon_wep_gml_sblddestroy() {
for (i = 0; (i < 360); i += 60) {
instance_create((x + lengthdir_x(25, i)), (y + lengthdir_y(25, i)), PortalClear);
;
repeat (2) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(25, i)), (y + lengthdir_y(25, i)), MeatExplosion)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
var __hm_other5=scrHMOther(other);
creator = __hm_other5.creator;
;
}
}
if(__hm_break3) break;
}}
}
}
scrHMSoundPitchVolume(sndBloodCannonEnd, 0.5, 2);
;
for (i = 0; (i < 360); i += 90) {
{ var __hm_with6 = scrHMInstances(instance_create(x, y, BloodBall)), __hm_break8=false;
for (var __hm_index7=0; __hm_index7<array_length(__hm_with6); ++__hm_index7) {
if(instance_exists(__hm_with6[__hm_index7])) with (__hm_with6[__hm_index7]) {
{
var __hm_other9=scrHMOther(other);
team = __hm_other9.team;
;
var __hm_other10=scrHMOther(other);
creator = __hm_other10.creator;
;
var __hm_other11=scrHMOther(other);
direction = ((__hm_other11.direction + __hm_other11.i) + random_range((- 15), 15));
;
image_angle = direction;
;
speed = (4) * timescale;
;
}
}
if(__hm_break8) break;
}}
}
}

// IGotGunz/Super Flame Cannon.wep.gml::__load
function hm_IGotGunz_Super_Flame_Cannon_wep_gml___load() {

}

// IGotGunz/Super Flame Cannon.wep.gml::init
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/super flame cannon"].sprite = scrHMIGotGunzSpriteWeapon121("SuperFlameCannon.png", 3, 6);
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_name
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_name() {
return "SUPER FLAME CANNON";
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_sprt
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/super flame cannon"].sprite;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_type
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_type() {
return 4;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_auto
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_melee
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_melee() {
return false;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_load
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_load() {
return 72;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_cost
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_cost() {
return 16;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_swap
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_swap() {
return sndSwapExplosive;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_area
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_area() {
return 13;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_gold
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_gold() {
return false;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_text
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_text() {
return "HELLFIRE";
;
}

// IGotGunz/Super Flame Cannon.wep.gml::weapon_fire
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndFlameCannon, 0.5, 2);
;
scrHMWeaponPost(8, (- 8), 16);
;
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(10, gunangle)), (y + lengthdir_y(10, gunangle)), CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = sprFlameBall;
;
image_xscale = 2;
;
image_yscale = image_xscale;
;
mask_index = mskPlasma;
;
speed = (2) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
hitid = [sprite_index, "SUPER FLAME BALL"];
;
damage = 44;
;
knockback_speed = (22) * timescale;
;
on_wall = scrHMScriptRef(hm_IGotGunz_Super_Flame_Cannon_wep_gml_sflmwall);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Super_Flame_Cannon_wep_gml_sflmhit);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Super_Flame_Cannon_wep_gml_sflmdestroy);
;
on_step = scrHMScriptRef(hm_IGotGunz_Super_Flame_Cannon_wep_gml_sflmstep);
;
rotdir = choose((- 1), 1);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Super Flame Cannon.wep.gml::sflmstep
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_sflmstep() {
for (i = 0; (i < 360); i += 60) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, Flame)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.image_angle + __hm_other4.i);
;
speed = (6) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6.creator;
;
}
}
if(__hm_break3) break;
}}
}
image_angle += (5 * rotdir);
;
speed -= (0.005) * timescale;
;
if (((speed / timescale) <= 0)) {
instance_destroy();
}
}

// IGotGunz/Super Flame Cannon.wep.gml::sflmwall
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_sflmwall() {
instance_create(x, y, PortalClear);
;
speed -= (0.06) * timescale;
;
}

// IGotGunz/Super Flame Cannon.wep.gml::sflmhit
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_sflmhit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
if (((scrHMOther(other)).hp > 0)) {
var __hm_other2=scrHMOther(other);
speed -= ((__hm_other2.hp * 0.01)) * timescale;
}
}

// IGotGunz/Super Flame Cannon.wep.gml::sflmdestroy
function hm_IGotGunz_Super_Flame_Cannon_wep_gml_sflmdestroy() {
for (i = 0; (i < 360); i += 60) {
instance_create((x + lengthdir_x(25, i)), (y + lengthdir_y(25, i)), PortalClear);
;
}
scrHMSoundPitchVolume(sndFlameCannonEnd, 0.5, 2);
;
for (i = 0; (i < 360); i += 90) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, FlameBall)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
team = __hm_other4.team;
;
var __hm_other5=scrHMOther(other);
creator = __hm_other5.creator;
;
var __hm_other6=scrHMOther(other);
direction = ((__hm_other6.direction + __hm_other6.i) + random_range((- 15), 15));
;
image_angle = direction;
;
speed = (4) * timescale;
;
}
}
if(__hm_break3) break;
}}
}
for (i = 0; (i < 360); i += 5) {
{ var __hm_with7 = scrHMInstances(instance_create(x, y, Flame)), __hm_break9=false;
for (var __hm_index8=0; __hm_index8<array_length(__hm_with7); ++__hm_index8) {
if(instance_exists(__hm_with7[__hm_index8])) with (__hm_with7[__hm_index8]) {
{
var __hm_other10=scrHMOther(other);
direction = (__hm_other10.image_angle + __hm_other10.i);
;
speed = (8) * timescale;
;
var __hm_other11=scrHMOther(other);
team = __hm_other11.team;
;
var __hm_other12=scrHMOther(other);
creator = __hm_other12.creator;
;
}
}
if(__hm_break9) break;
}}
}
}

// IGotGunz/Super Frog Blaster.wep.gml::__load
function hm_IGotGunz_Super_Frog_Blaster_wep_gml___load() {

}

// IGotGunz/Super Frog Blaster.wep.gml::init
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/super frog blaster"].sprite = scrHMIGotGunzSpriteWeapon121("SuperFrogBlaster.png", 0, 6);
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_name
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_name() {
return "SUPER FROG BLASTER";
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_sprt
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/super frog blaster"].sprite;
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_type
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_type() {
return 1;
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_auto
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_load
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_load() {
return 26;
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_cost
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_cost() {
return 10;
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_swap
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_swap() {
return sndSwapMachinegun;
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_area
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_area() {
return (- 1);
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_text
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_text() {
return "HERR FROSCH";
;
}

// IGotGunz/Super Frog Blaster.wep.gml::weapon_fire
function hm_IGotGunz_Super_Frog_Blaster_wep_gml_weapon_fire() {
scrHMWeaponPost(6, (- 6), 12);
;
scrHMSoundPitchVolume(sndFrogPistol, 0.7, 1);
;
repeat (4) {
for (i = (- 30); (i < 20); i += 10) {
{ var __hm_with1 = scrHMInstances(instance_create(x, y, EnemyBullet2)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = ((__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy)) + (random_range((- 2), 2) * __hm_other4.accuracy));
;
image_angle = direction;
;
speed = (random_range(6, 12)) * timescale;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
}
}
if(__hm_break3) break;
}}
}
}
scrHMMotionAdd(gunangle, (- 4));
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::__load
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml___load() {

}

// IGotGunz/Super Lightning Cannon.wep.gml::init
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/super lightning cannon"].sprite = scrHMIGotGunzSpriteWeapon121("SuperLightningCannon.png", 4, 5);
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_name
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_name() {
return "SUPER LIGHTNING CANNON";
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_sprt
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/super lightning cannon"].sprite;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_type
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_type() {
return 5;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_auto
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_melee
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_melee() {
return false;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_load
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_load() {
return 120;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_cost
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_cost() {
return 24;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_swap
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_swap() {
return sndSwapEnergy;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_area
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_area() {
return 15;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_gold
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_gold() {
return false;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_text
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_text() {
return "RAGING STORM";
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::weapon_fire
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndLightningCannonUpg, 0.5, 2);
;
scrHMWeaponPost(8, (- 8), 16);
;
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x(10, gunangle)), (y + lengthdir_y(10, gunangle)), CustomProjectile)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
sprite_index = sprLightningBall;
;
image_xscale = 2;
;
image_yscale = image_xscale;
;
mask_index = mskPlasma;
;
speed = (2) * timescale;
;
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (random_range((- 3), 3) * __hm_other4.accuracy));
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
typ = 1;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
hitid = [sprite_index, "SUPER LIGHTNING BALL"];
;
damage = (90 + (scrHMGetSkill(17) * 30));
;
knockback_speed = (22) * timescale;
;
on_wall = scrHMScriptRef(hm_IGotGunz_Super_Lightning_Cannon_wep_gml_slcwall);
;
on_hit = scrHMScriptRef(hm_IGotGunz_Super_Lightning_Cannon_wep_gml_slchit);
;
on_destroy = scrHMScriptRef(hm_IGotGunz_Super_Lightning_Cannon_wep_gml_slcdestroy);
;
on_step = scrHMScriptRef(hm_IGotGunz_Super_Lightning_Cannon_wep_gml_slcstep);
;
}
}
if(__hm_break3) break;
}}
}

// IGotGunz/Super Lightning Cannon.wep.gml::slcstep
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_slcstep() {
scrLightningCreate(x, y, random(360), irandom_range(6, 18));
speed -= (0.008) * timescale;
;
if (((speed / timescale) <= 0)) {
instance_destroy();
}
}

// IGotGunz/Super Lightning Cannon.wep.gml::slcwall
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_slcwall() {
instance_create(x, y, PortalClear);
;
speed -= (0.02) * timescale;
;
}

// IGotGunz/Super Lightning Cannon.wep.gml::slchit
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_slchit() {
var __hm_other1=scrHMOther(other);
scrHMIGotGunzProjectileHit121(__hm_other1, damage, (knockback_speed / timescale));
;
if (((scrHMOther(other)).hp > 0)) {
var __hm_other2=scrHMOther(other);
speed -= ((__hm_other2.hp * 0.01)) * timescale;
}
}

// IGotGunz/Super Lightning Cannon.wep.gml::slcdestroy
function hm_IGotGunz_Super_Lightning_Cannon_wep_gml_slcdestroy() {
for (i = 0; (i < 360); i += 60) {
instance_create((x + lengthdir_x(25, i)), (y + lengthdir_y(25, i)), PortalClear);
;
repeat (2) {
scrLightningCreate(x, y, i, irandom_range(12, 24));
}
}
scrHMSoundPitchVolume(sndLightningCannonEnd, 0.5, 2);
;
for (i = 0; (i < 360); i += 90) {
{ var __hm_with10 = scrHMInstances(instance_create(x, y, LightningBall)), __hm_break12=false;
for (var __hm_index11=0; __hm_index11<array_length(__hm_with10); ++__hm_index11) {
if(instance_exists(__hm_with10[__hm_index11])) with (__hm_with10[__hm_index11]) {
{
var __hm_other13=scrHMOther(other);
team = __hm_other13.team;
;
var __hm_other14=scrHMOther(other);
creator = __hm_other14.creator;
;
var __hm_other15=scrHMOther(other);
direction = ((__hm_other15.direction + __hm_other15.i) + random_range((- 15), 15));
;
image_angle = direction;
;
speed = (3) * timescale;
;
}
}
if(__hm_break12) break;
}}
}
}

// IGotGunz/Trowel.wep.gml::__load
function hm_IGotGunz_Trowel_wep_gml___load() {

}

// IGotGunz/Trowel.wep.gml::init
function hm_IGotGunz_Trowel_wep_gml_init() {
global.hm_module_vars[$ "weapon:igotgunz/trowel"].sprite = scrHMIGotGunzSpriteWeapon121("Trowel.png", 0, 5);
;
}

// IGotGunz/Trowel.wep.gml::weapon_name
function hm_IGotGunz_Trowel_wep_gml_weapon_name() {
return "TROWEL";
;
}

// IGotGunz/Trowel.wep.gml::weapon_sprt
function hm_IGotGunz_Trowel_wep_gml_weapon_sprt() {
return global.hm_module_vars[$ "weapon:igotgunz/trowel"].sprite;
;
}

// IGotGunz/Trowel.wep.gml::weapon_type
function hm_IGotGunz_Trowel_wep_gml_weapon_type() {
return 0;
;
}

// IGotGunz/Trowel.wep.gml::weapon_auto
function hm_IGotGunz_Trowel_wep_gml_weapon_auto() {
return false;
;
}

// IGotGunz/Trowel.wep.gml::weapon_melee
function hm_IGotGunz_Trowel_wep_gml_weapon_melee() {
return true;
;
}

// IGotGunz/Trowel.wep.gml::weapon_load
function hm_IGotGunz_Trowel_wep_gml_weapon_load() {
return 16;
;
}

// IGotGunz/Trowel.wep.gml::weapon_cost
function hm_IGotGunz_Trowel_wep_gml_weapon_cost() {
return 0;
;
}

// IGotGunz/Trowel.wep.gml::weapon_swap
function hm_IGotGunz_Trowel_wep_gml_weapon_swap() {
return sndSwapSword;
;
}

// IGotGunz/Trowel.wep.gml::weapon_area
function hm_IGotGunz_Trowel_wep_gml_weapon_area() {
return 3;
;
}

// IGotGunz/Trowel.wep.gml::weapon_gold
function hm_IGotGunz_Trowel_wep_gml_weapon_gold() {
return 0;
;
}

// IGotGunz/Trowel.wep.gml::weapon_text
function hm_IGotGunz_Trowel_wep_gml_weapon_text() {
return "EXTREME GARDENING";
;
}

// IGotGunz/Trowel.wep.gml::weapon_fire
function hm_IGotGunz_Trowel_wep_gml_weapon_fire() {
scrHMSoundPitchVolume(sndShovel, 2, 1);
;
scrHMWeaponPost(0, 4, 12);
;
for (i = (- 20); (i <= 20); i += 20) {
{ var __hm_with1 = scrHMInstances(instance_create((x + lengthdir_x((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), (y + lengthdir_y((scrHMGetSkill(13) * 12), (gunangle + (i * accuracy)))), Shank)), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
var __hm_other4=scrHMOther(other);
direction = (__hm_other4.gunangle + (__hm_other4.i * __hm_other4.accuracy));
;
speed = ((2 * (scrHMGetSkill(13) + 2))) * timescale;
;
image_angle = direction;
;
var __hm_other5=scrHMOther(other);
team = __hm_other5.team;
;
var __hm_other6=scrHMOther(other);
creator = __hm_other6;
;
damage = 8;
;
canfix = 0;
;
}
}
if(__hm_break3) break;
}}
}
wepangle = (- wepangle);
;
scrHMMotionAdd(gunangle, 2.5);
;
}

// IGotGunz/secretweps.mod.gml::__load
function hm_IGotGunz_secretweps_mod_gml___load() {

}

// IGotGunz/secretweps.mod.gml::step
function hm_IGotGunz_secretweps_mod_gml_step() {
{ var __hm_with1 = scrHMInstances(Player), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
if (((wep == scrHMWeaponResolve(120)) && (GameCont.area == scrHMAreaResolve(0)))) {
{
wep = scrHMWeaponResolve("super frog blaster");
;
}
}
if (((bwep == scrHMWeaponResolve(120)) && (GameCont.area == scrHMAreaResolve(0)))) {
{
bwep = scrHMWeaponResolve("super frog blaster");
;
}
}
if (((wep == scrHMWeaponResolve(127)) && (GameCont.area == scrHMAreaResolve(0)))) {
{
wep = scrHMWeaponResolve("golden super frog blaster");
;
}
}
if (((bwep == scrHMWeaponResolve(127)) && (GameCont.area == scrHMAreaResolve(0)))) {
{
bwep = scrHMWeaponResolve("golden super frog blaster");
;
}
}
}
}
if(__hm_break3) break;
}}
}
