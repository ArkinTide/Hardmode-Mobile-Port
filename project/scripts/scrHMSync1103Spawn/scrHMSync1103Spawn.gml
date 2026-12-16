// Native followup18 remote extra-boss placement, adapted to mobile Player.hp.
// Generation-only: keep the existing kind pool, masks, water-pool builder,
// population limits, AI, loot and loop health rules in the host helpers.
function scrHMExtraPlayerDistance21103(_x,_y) {
    var _nearest=1000000000000,_living=0;
    with(Player) if(hp>0) {
        var _dx=x-_x,_dy=y-_y;
        _nearest=min(_nearest,_dx*_dx+_dy*_dy);
        _living++;
    }
    if(!_living) with(Player) {
        var _dx=x-_x,_dy=y-_y;
        _nearest=min(_nearest,_dx*_dx+_dy*_dy);
    }
    return _nearest;
}

function scrHMExtraTile1103(_kind,_dense=false) {
    var _available=[],_farthest=0;
    with(Floor) {
        var _px=x+16,_py=y+16;
        var _distance2=scrHMExtraPlayerDistance21103(_px,_py);
        if(_distance2<25600) continue;
        if(!_dense) {
            if(collision_circle(_px,_py,32,[enemy,chestprop,CustomHitme],false,true)!=noone) continue;
        } else {
            var _mask=scrHMExtraMask122(_kind);
            var _left=_px-sprite_get_xoffset(_mask),_top=_py-sprite_get_yoffset(_mask);
            if(collision_rectangle(_left+sprite_get_bbox_left(_mask)-2,_top+sprite_get_bbox_top(_mask)-2,
                _left+sprite_get_bbox_right(_mask)+2,_top+sprite_get_bbox_bottom(_mask)+2,
                [enemy,chestprop,CustomHitme],false,true)!=noone) continue;
        }
        if(!hm_arkintide_mod_gml_hm_extra_fit(_kind,_px,_py)) continue;
        array_push(_available,[id,_distance2]);
        _farthest=max(_farthest,_distance2);
    }
    if(!array_length(_available)) return noone;
    var _threshold=max(25600,_farthest*.64);
    if(_farthest>=102400) _threshold=max(102400,_threshold);
    var _chosen=noone,_choices=0,_wet_chosen=noone,_wet_choices=0;
    for(var _i=0;_i<array_length(_available);++_i) {
        var _entry=_available[_i];
        if(_entry[1]<_threshold) continue;
        var _tile=_entry[0];
        if(!instance_exists(_tile)) continue;
        _choices++;
        if(irandom(_choices-1)==0) _chosen=_tile;
        if(_kind=="rat" && hm_arkintide_mod_gml_hm_extra_water_fit(_tile.x+16,_tile.y+16)) {
            _wet_choices++;
            if(irandom(_wet_choices-1)==0) _wet_chosen=_tile;
        }
    }
    if(instance_exists(_wet_chosen)) return _wet_chosen;
    return _chosen;
}


function scrHMGuardianOnly122() {
    return instance_exists(GameCont) && GameCont.area==scrHMAreaResolve("palace") && GameCont.subarea==3
        && instance_exists(variable_instance_get(GameCont,"hm_solo_guardian122")??noone);
}
function scrHMGuardianSweep122() {
    if(!scrHMGuardianOnly122()) return;
    var _boss=GameCont.hm_solo_guardian122;
    with(enemy) if(id!=_boss) instance_destroy(id,false);
    with(becomenemy) instance_destroy(id,false);
    with(NecroReviveArea) instance_destroy(id,false);
    with(WantRevivePopoFreak) instance_destroy(id,false);
    with(CustomObject) if(array_contains(["hm_messenger_revive_timer","hm_hunter_pending","wanttitank","wantravenboss","hm_robot_gate","hm_infantry_gate"],self[$ "name"]??"")) instance_destroy(id,false);
    with(Portal) if(!(self[$ "hm_guardian_victory122"]??false)) instance_destroy(id,false);
    hm_arkintide_mod_gml_hm_camp_police_clear();
}
function scrHMExtraBlocked122() {
    if(!instance_exists(GameCont) || GameCont.loops<3) return true;
    var _a=GameCont.area;
    return _a==0 || _a==area_vault || _a==scrHMAreaResolve("throne") || _a==scrHMAreaResolve("end")
        || (_a==scrHMAreaResolve("palace") && GameCont.subarea==5)
        || (scrHMPoliceArea107(_a) && GameCont.subarea==5)
        || instance_exists(CrownPed) || instance_exists(CrownPickup) || instance_exists(VaultStatue)
        || (variable_instance_get(GameCont,"hm_crown_route")??0)==2 || scrHMGuardianOnly122();
}
// Run one authoritative roll per generated room. A zero is an intentional b25 result.
function scrHMExtraPopulation1103() {
    if(instance_exists(GenCont) || !instance_exists(Player) || !instance_exists(Floor) || scrHMExtraBlocked122()) return;
    var _pool=hm_arkintide_mod_gml_hm_extra_pool(GameCont.area);
    if(!array_length(_pool)) return;
    if((variable_instance_get(GameCont,"hm_extra_rolled122")??-1)>=0) return;
    GameCont.hm_extra_room_started=current_frame;
    GameCont.hm_extra_rolled122=irandom_range(0,hm_arkintide_mod_gml_hm_extra_limit(GameCont.loops));
    GameCont.hm_extra_arrived122=0;
    repeat(GameCont.hm_extra_rolled122) {
        var _start=irandom(array_length(_pool)-1),_placed=false;
        // Dense mobile maps can have no 32px circles left. Try the same full
        // floor and wall mask, testing actual body clearance on the second pass.
        for(var _pass=0;_pass<2 && !_placed;++_pass) {
            for(var _retry=0;_retry<array_length(_pool);++_retry) {
                var _kind=_pool[(_start+_retry) mod array_length(_pool)];
                var _tile=scrHMExtraTile1103(_kind,_pass==1);
                if(!instance_exists(_tile)) continue;
                var _actor=hm_arkintide_mod_gml_hm_extra_spawn(_kind,_tile.x+16,_tile.y+16);
                if(!instance_exists(_actor)) continue;
                _actor.hm_natural_extra122=true;
                GameCont.hm_extra_arrived122++;
                _placed=true;
                break;
            }
        }
    }
}
function scrHMSewerKind122(_kind) {
    if(GameCont.loops<1 || GameCont.area!=scrHMAreaResolve("sewers")) return _kind;
    var _cap=clamp(GameCont.subarea,1,3)+1;
    if(_kind==Ratking && instance_number(Ratking)>=_cap) return Rat;
    if(_kind==SuperFireBaller && instance_number(SuperFireBaller)>=_cap) return FireBaller;
    return _kind;
}
function scrHMGunnerSpace122(_x,_y,_others) {
    for(var _i=0;_i<array_length(_others);++_i) {
        var _g=_others[_i];
        if(instance_exists(_g) && point_distance(_x,_y,_g.x,_g.y)<96) return false;
    }
    return hm_arkintide_mod_gml_hm_throne_clear(_x,_y,mskBanditBoss);
}
function scrHMGunnerSpawn122(_x,_y) {
    var _others=scrHMMatching(CustomEnemy,"name","Minigunner");
    var _bx=_x,_by=_y;
    if(!scrHMGunnerSpace122(_x,_y,_others)) {
        var _best=16385;
        for(var _dy=-128;_dy<=128;_dy+=32) for(var _dx=-128;_dx<=128;_dx+=32) {
            var _d=_dx*_dx+_dy*_dy;
            if(_d==0 || _d>=_best || !scrHMGunnerSpace122(_x+_dx,_y+_dy,_others)) continue;
            _best=_d;_bx=_x+_dx;_by=_y+_dy;
        }
        if(_best==16385) return noone;
    }
    return hm_enemies_mod_gml_Minigunner_create(_bx,_by);
}
