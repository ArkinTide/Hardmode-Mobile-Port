// Source-owned routes and original b24 Throne behavior on the mobile host.
function scrHMCrownReset1103() {
    GameCont.hm_crown_route=0;GameCont.hm_crown_return=false;
    GameCont.hm_crown_vault_seen=false;GameCont.hm_crown_exit_ready=false;
}
function scrHMCrownEntry1103() {
    if(GameCont.area!=scrHMAreaResolve("palace") || GameCont.subarea!=4) return;
    GameCont.hm_crown_route=1;GameCont.hm_crown_return=true;
}
function scrHMCrownWatch1103() {
    var _route=variable_instance_get(GameCont,"hm_crown_route")??0;
    if(_route<2 && GameCont.area==scrHMAreaResolve("palace") && GameCont.subarea==4) {
        with(Portal) if(type==3 && (self[$ "hm_destination107"]??-1)==area_vault) scrHMCrownEntry1103();
    }
    // Keep area 100 owned by the host's actual crown-vault generator. A
    // CrownPickup may restore area/subarea before the return portal commits.
    if(_route==2 && GameCont.area!=area_vault) GameCont.hm_crown_exit_ready=true;
}
function scrHMCrownDestination1103(_destination) {
    if(_destination==area_vault && (variable_instance_get(GameCont,"hm_crown_route")??0)==1) {
        GameCont.hm_crown_route=2;GameCont.hm_crown_return=true;
        GameCont.hm_crown_vault_seen=true;
    }
}
function scrHMCrownExit1103() {
    if(!scrHMEnabled() || (variable_instance_get(GameCont,"hm_crown_route")??0)!=2) return;
    GameCont.hm_crown_route=3;GameCont.hm_crown_exit_ready=true;
    GameCont.hm_destination107=scrHMAreaResolve("throne");
    GameCont.hm_destination_sub107=1;
}

function scrHMElevatorAnchor1103() {
    if(GameCont.area!=scrHMAreaResolve("elevator") || instance_exists(GenCont)) return;
    var _device=noone;
    with(CustomHitme) if(name=="elevator") {_device=id;break;}
    if(!instance_exists(_device)) return;
    with(Corpse) {do_portal=false;alarm[0]=-1;}
    with(CustomObject) if(name=="hm_techcorpse") {do_portal=false;hm_exit_delay=-1;}
    with(Portal) {
        type=2;scrHMIDPDPortalSprite1102();
        if(endgame==100) {x=_device.x;y=_device.y-16;hm_elevator_owned=true;}
        _device.hm_elevator_exit=id;
    }
}
function scrHMElevatorStep1103() {
    sprite_index=spr_idle;mask_index=mskNone;
    scrHMElevatorAnchor1103();
    if(instance_exists(SpiralCont) || instance_exists(Spiral) || instance_exists(hm_elevator_exit)) return;
    if(!hm_arkintide_mod_gml_hm_combat_clear()) {hm_elevator_wait=40;return;}
    if(--hm_elevator_wait>0) return;
    hm_elevator_exit=instance_create(x,y-16,Portal);
    with(hm_elevator_exit) {type=2;hm_elevator_owned=true;scrHMIDPDPortalSprite1102();}
}


function scrHMThroneGateDefer1103() {
    if(!scrHMEnabled() || !instance_exists(GameCont) || GameCont.area!=scrHMAreaResolve("throne")) return false;
    if(variable_instance_get(GameCont,"hm_gate_sent122")??false) {instance_destroy(id,false);return true;}
    hm_throne_gate_deferred1103=true;visible=false;image_speed=0;
    for(var _i=0;_i<12;++_i) alarm[_i]=-1;
    return true;
}
function scrHMThroneGateTick1103() {
    if(GameCont.area!=scrHMAreaResolve("throne") || (variable_instance_get(GameCont,"hm_gate_sent122")??false)) return;
    if(!scrHMReadyTick() || instance_exists(GenCont) || !instance_exists(Player) || instance_exists(SpiralCont)
       || UberCont.paused || lockstep_stop || instance_exists(HMWorld.hm_portrait_active) || scrHMThroneSecond1104()) return;
    if((variable_instance_get(GameCont,"hm_throne_gate_frame")??-1)==HMWorld.logic_serial) return;
    GameCont.hm_throne_gate_frame=HMWorld.logic_serial;
    GameCont.hm_throne_gate_wait=max(0,(variable_instance_get(GameCont,"hm_throne_gate_wait")??90)-1);
    if(GameCont.hm_throne_gate_wait>0) return;
    var _near=[],_far=[],_seen={};
    with(Floor) {
        var _px=x+16,_py=y+16,_d=scrHMExtraPlayerDistance21103(_px,_py);
        if(_d<5184 || _d>50176 || !hm_arkintide_mod_gml_hm_throne_clear(_px,_py,mskBandit)
            || collision_circle(_px,_py,12,[prop,CustomHitme],false,true)!=noone) continue;
        var _k=string(_px)+":"+string(_py);
        if(_seen[$ _k]??false) continue;
        _seen[$ _k]=true;
        if(_d<=25600) array_push(_near,id);else array_push(_far,id);
    }
    if(!array_length(_near) && !array_length(_far)) {GameCont.hm_throne_gate_wait=10;return;}
    var _pending=[];
    with(IDPDSpawn) if(self[$ "hm_throne_gate_deferred1103"]??false) array_push(_pending,id);
    var _loops=max(0,floor(GameCont.loops)),_count=1+3*_loops,_a=0,_b=0;
    for(var _n=0;_n<_count;++_n) {
        if(_a+_b==0) {_a=array_length(_near);_b=array_length(_far);}
        var _idx=irandom((_a>0?_a:_b)-1),_tile;
        if(_a>0) {_tile=_near[_idx];_near[_idx]=_near[--_a];_near[_a]=_tile;}
        else {_tile=_far[_idx];_far[_idx]=_far[--_b];_far[_b]=_tile;}
        var _gate=array_length(_pending)>0?array_pop(_pending):instance_create(_tile.x+16,_tile.y+16,IDPDSpawn);
        with(_gate) {
            x=_tile.x+16;y=_tile.y+16;
            hm_throne_gate_deferred1103=false;hm_throne_arrival122=true;visible=true;
            sprite_index=sprIDPDPortalStart;image_index=0;image_speed=.4*timescale;
            elite=_loops>0 && random(max(1,6-_loops))<1;
            alarm[0]=43+3*_n;GameCont.popolevel++;
        }
    }
    for(var _i=0;_i<array_length(_pending);++_i) instance_destroy(_pending[_i],false);
    GameCont.hm_gate_sent122=true;
    snd_play(sndIDPDPortalSpawn);
}
function scrHMThroneWinHeld1103() {
    return GameCont.area==scrHMAreaResolve("throne")
        && !(variable_instance_get(GameCont,"hm_followup_throne_second_dead")??false);
}
function scrHMThroneTick1103() {
}

function scrHMThronePlatformTick120() {
    if(!scrHMThroneSecond1104() || instance_exists(GenCont)) return;
    scrHMThronePoliceClear1104();
    if(!is_struct(variable_instance_get(GameCont,"hm_throne_platform120"))) scrHMThroneCapturePlatform120();
    if((variable_instance_get(GameCont,"hm_followup_throne_second_dead")??false)
       && !(variable_instance_get(GameCont,"hm_throne_exit_opened120")??false)
       && !instance_exists(SpiralCont) && !instance_exists(NothingSpiral)) {
        var _spiral=instance_create(0,0,SpiralCont);
        with(_spiral) {noreloadplease=1;depth=10;}
        scrHMBindDraw(scrHMThroneOutroDraw120,9);
    }
}

function scrHMThroneTwoAlive120() {
    if(!scrHMThroneSecond1104() || (variable_instance_get(GameCont,"hm_followup_throne_second_dead")??false)) return false;
    var _boss=variable_instance_get(GameCont,"hm_throne_two120")??noone;
    return instance_exists(_boss) && _boss.hp>0;
}

function scrHMThroneTileVisible120(_tile) {
    return instance_exists(_tile) && _tile.visible && _tile.image_alpha>0
        && _tile.sprite_index!=mskNone && sprite_exists(_tile.sprite_index);
}

function scrHMThroneCapturePlatform120() {
    var _platform={cells:{},rows:{},left:infinity,top:infinity,right:-infinity,bottom:-infinity};
    with(Floor) if(scrHMThroneTileVisible120(id)) {
        var _size=instance_is(id,FloorExplo)?16:32;
        var _x0=floor(x/16),_x1=ceil((x+_size)/16)-1;
        var _y0=floor(y/16),_y1=ceil((y+_size)/16)-1;
        var _row_key=string(_y0);
        var _row=variable_struct_get(_platform.rows,_row_key)??[];
        array_push(_row,id);
        variable_struct_set(_platform.rows,_row_key,_row);
        for(var _gy=_y0;_gy<=_y1;++_gy) for(var _gx=_x0;_gx<=_x1;++_gx) {
            var _key=string(_gx)+":"+string(_gy);
            var _tiles=variable_struct_get(_platform.cells,_key)??[];
            array_push(_tiles,id);
            variable_struct_set(_platform.cells,_key,_tiles);
        }
        _platform.left=min(_platform.left,x);_platform.top=min(_platform.top,y);
        _platform.right=max(_platform.right,x+_size);_platform.bottom=max(_platform.bottom,y+_size);
        nokill=true;
        depth=min(depth,8);
    }
    if(_platform.left==infinity) return;
    GameCont.hm_throne_platform120=_platform;
    GameCont.hm_followup_throne_bounds=[_platform.left,_platform.top,_platform.right,_platform.bottom];
}

function scrHMThroneFloorPoint120(_x,_y) {
    var _platform=variable_instance_get(GameCont,"hm_throne_platform120");
    if(!is_struct(_platform)) return position_meeting(_x,_y,Floor);
    var _key=string(floor(_x/16))+":"+string(floor(_y/16));
    var _tiles=variable_struct_get(_platform.cells,_key)??[];
    for(var _i=0;_i<array_length(_tiles);++_i) {
        var _tile=_tiles[_i];
        if(!scrHMThroneTileVisible120(_tile)) continue;
        var _size=instance_is(_tile,FloorExplo)?16:32;
        if(_x>=_tile.x && _x<_tile.x+_size && _y>=_tile.y && _y<_tile.y+_size) return true;
    }
    return false;
}

function scrHMThroneDrawPlatform120() {
    var _platform=variable_instance_get(GameCont,"hm_throne_platform120");
    if(!is_struct(_platform)) return;
    var _left=view_xview-64,_right=view_xview+view_width+64;
    var _top=floor((view_yview-96)/16),_bottom=floor((view_yview+view_height+32)/16);
    for(var _gy=_top;_gy<=_bottom;++_gy) {
        var _tiles=variable_struct_get(_platform.rows,string(_gy))??[];
        for(var _i=0;_i<array_length(_tiles);++_i) {
            var _tile=_tiles[_i];
            if(!scrHMThroneTileVisible120(_tile) || _tile.x<_left || _tile.x>_right) continue;
            if(instance_is(_tile,FloorExplo)) scrHMDrawSprite(sprBackFloorSmall,_tile.image_index,_tile.x,_tile.y);
            else {
                scrHMDrawSprite(sprBackFloor2,_tile.image_index,_tile.x,_tile.y);
                scrHMDrawSprite(sprBackFloor,_tile.image_index,_tile.x,_tile.y);
            }
        }
    }
}

function scrHMThroneOutroDraw120() {
    scrDrawSpiral();
    scrHMThroneDrawPlatform120();
}
function scrHMThroneOpenWalls1103() {
// Retired: waking the Throne must preserve walls and their collision.
}
function scrHMRouteTick1103() {
    if(!instance_exists(GameCont)) return;
    scrHMCrownWatch1103();scrHMElevatorAnchor1103();scrHMThroneGateTick1103();scrHMThroneTick1103();
}
