// Explicit host contracts for Hardmode 1.0.4.
function scrHMTitankHealth() {
    if(!(self[$ "hm_feet_ready"]??false) || hp<0) return;
    var _alive=0;
    for(var _i=0;_i<legs;++_i) {
        var _foot=hm_feet[_i];
        var _health=instance_exists(_foot)?max(0,_foot.hp):0;
        foot_hp[_i]=_health;
        if(_health>0) _alive++;
    }
    hp=_alive;
}

function scrHMUnlockArea(_area, _subarea = 0) {
    if(!scrHMEnabled()) return _area;
    switch(scrHMAreaKey(_area)) {
        case "area:sewers": return area_sewers;
        case "area:turtles": return area_pizza_sewers;
        case "area:ravenboss": case "area:junkyard": return area_scrapyards;
        case "area:venuz":
            if (_subarea >= 1) return area_mansion;
            break;
        case "area:caves": return area_caves;
        case "area:cavesinv": return area_cursed_caves;
        case "area:city": return area_city;
        case "area:labs": return area_labs;
        case "area:jungle": return area_jungle;
        case "area:HQ": return area_hq;
        case "area:palace": return area_palace;
        case "area:nightdesert": return area_desert;
    }
    return _area;
}

function scrHMManholeCreate(_x,_y) {
    var _lid=instance_create(_x,_y,PizzaEntrance);
    // Floor tiles have varying fractional depths after the ten-tick bank
    // setup. Keep the lid over both dry floors and the water top overlay.
    _lid.depth=1;
    return _lid;
}

function scrHMWaterKey(_x,_y) {return string(floor(_x/16))+","+string(floor(_y/16));}

function scrHMWaterMap() {
    var _map={};
    with(Floor) if(traction==2) {
        for(var _xx=x;_xx<x+32;_xx+=16) for(var _yy=y;_yy<y+32;_yy+=16)
            _map[$ scrHMWaterKey(_xx,_yy)]=true;
    }
    // Newly broken banks can overlap a former water cell. Dry, walkable
    // collision tiles take precedence; decorative 40px water caps do not.
    with(Floor) if(traction!=2) {
        var _width=(object_index==FloorExplo)?16:32;
        for(var _xx=x;_xx<x+_width;_xx+=16) for(var _yy=y;_yy<y+_width;_yy+=16)
            _map[$ scrHMWaterKey(_xx,_yy)]=false;
    }
    HMWorld.hm_water_map=_map;
    scrHMWaterRects109();
    HMWorld.hm_water_floors=instance_number(Floor);
}

function scrHMWaterAt(_x,_y) {
    if(is_undefined(variable_instance_get(HMWorld,"hm_water_map")) || (variable_instance_get(HMWorld,"hm_water_floors")??-1)!=instance_number(Floor)) scrHMWaterMap();
    return scrHMWaterExact109(_x,_y);
}

function scrHMSwimLeave() {
    swimming=false;
    canfly=self[$ "hm_swim_fly"]??false;
    image_alpha=self[$ "hm_swim_alpha"]??1;
    spr_shadow=self[$ "shd_"]??spr_shadow;
}

function scrHMSewerTick() {
scrHMSewerTick1103();
}

function scrHMWallFillBegin() {
    if(!scrHMEnabled() || !instance_exists(Floor)) return;
    var _seed=instance_nearest(10016,10016,Floor);
    var _left=_seed.x,_right=_seed.x+32,_top=_seed.y,_bottom=_seed.y+32;
    // The gameplay map lives around (10000,10000), outside the nominal
    // GameMaker room dimensions. Exclude the distant menu diorama by
    // growing the connected level bounds from the actual spawn floor.
    var _changed=true;
    while(_changed) {
        _changed=false;
        with(Floor) if(x<=_right+32 && x+32>=_left-32 && y<=_bottom+32 && y+32>=_top-32) {
            var _l=min(_left,x),_r=max(_right,x+32),_t=min(_top,y),_b=max(_bottom,y+32);
            if(_l!=_left||_r!=_right||_t!=_top||_b!=_bottom) _changed=true;
            _left=_l;_right=_r;_top=_t;_bottom=_b;
        }
    }
    // Include disconnected Venus rooms behind unopened doors.
    if(GameCont.area==scrHMAreaResolve("venuz")) {
        // Authored Venus maps use coordinates near zero, separate from the
        // host's temporary generation seed at (10000,10000).
        _seed=instance_nearest(0,0,Floor);
        _left=_seed.x;_right=_seed.x+32;_top=_seed.y;_bottom=_seed.y+32;
        with(Floor) if(point_distance(x,y,_seed.x,_seed.y)<4096) {_left=min(_left,x);_right=max(_right,x+32);_top=min(_top,y);_bottom=max(_bottom,y+32);}
        with(CustomObject) if(name=="floor" && point_distance(x,y,_seed.x,_seed.y)<4096) {_left=min(_left,x);_right=max(_right,x+32);_top=min(_top,y);_bottom=max(_bottom,y+32);}
    }
    // Static cells have no Step/Draw work. Populate during generation in
    // bounded batches; keep ordinary Wall identity for native collisions,
    // explosions and the MOD's authored wall-spawn enemies.
    hm_fill_left=floor((_left-256)/16)*16;hm_fill_right=ceil((_right+256)/16)*16;
    hm_fill_y=floor((_top-256)/16)*16;hm_fill_bottom=ceil((_bottom+256)/16)*16;
    hm_fill_x=hm_fill_left;hm_fill_active=true;
}

function scrHMWallFillStep() {return scrHMFillStep106();}
function scrHMWallFillStep104Legacy() {
    if(!(self[$ "hm_fill_active"]??false)) return true;
    repeat(512) {
        var _xx=hm_fill_x,_yy=hm_fill_y;
        if(!position_meeting(_xx+8,_yy+8,Floor) && !position_meeting(_xx+8,_yy+8,Wall)) {
            with(instance_create(_xx,_yy,Wall)) {visible=false;hm_interior_wall=true;}
        }
        hm_fill_x+=16;
        if(hm_fill_x>=hm_fill_right) {hm_fill_x=hm_fill_left;hm_fill_y+=16;}
        if(hm_fill_y>=hm_fill_bottom) {hm_fill_active=false;return true;}
    }
    return false;
}

function scrHMWallBreakUpdate104() {
    var _walls=ds_list_create(),_cx=x,_cy=y;
    collision_rectangle_list(x-48,y-48,x+48,y+48,Wall,false,false,_walls,false);
    for(var _i=0;_i<ds_list_size(_walls);++_i) with(_walls[| _i]) {
        if(point_distance(x,y,_cx,_cy)>32) continue;
        if(position_meeting(x,y,FloorExplo)) {instance_destroy();continue;}
        visible=place_meeting(x,y+16,Floor);
        if(place_free(x-16,y)) l=0; else l=4;
        if(place_free(x+16,y)) w=24-l; else w=20-l;
        if(place_free(x,y-16)) r=0; else r=4;
        if(place_free(x,y+16)) h=24-r; else h=20-r;
    }
    ds_list_destroy(_walls);
}

function scrHMWallThemeStart(_origin) {scrHMCaveWallWave111(_origin);}

function scrHMWallThemeTick() {
    var _queue=self[$ "hm_wall_theme_queue"]??[],_index=self[$ "hm_wall_theme_index"]??0;
    if(_index>=array_length(_queue)) return;
    // A batch uses one area theme. Resolve each sprite at most once per batch.
    var _prefix="sprWall"+string(GameCont.area);
    var _trans=undefined,_bottom=undefined,_top=undefined,_outer=undefined;
    repeat(256) {
        var _item=_queue[_index];
        if(_item[1]>logic_serial) break;
        if(instance_exists(_item[0])) {
            if(_item[2]) {
                _trans ??= scrHMAssetIndex(_prefix+"Trans");
                _item[0].sprite_index=_trans;
            } else {
                if(is_undefined(_bottom)) {
                    _bottom=scrHMAssetIndex(_prefix+"Bot");
                    _top=scrHMAssetIndex(_prefix+"Top");
                    _outer=scrHMAssetIndex(_prefix+"Out");
                }
                _item[0].sprite_index=_bottom;
                _item[0].topspr=_top;
                _item[0].outspr=_outer;
            }
        }
        _index++;
        if(_index>=array_length(_queue)) break;
    }
    hm_wall_theme_index=_index;
    if(_index>=array_length(_queue)) hm_wall_theme_queue=[];
}

function scrHMBossFreeze104(_focus=noone) {
    var _intro=noone;
    with(CustomObject) if(name=="bossintro") {_intro=id;break;}
    if(!instance_exists(_intro) || variable_instance_exists(_intro,"hm_portrait_records")) return;
    var _records=[],_fields=["alrm0","alrm1","alrm2","alrm3","alrm4","walk"];
    var _actors=scrHMInstances([hitme,projectile,RavenFly]);
    for(var _actor=0;_actor<array_length(_actors);++_actor) with(_actors[_actor]) {
        var _timers=[];
        for(var _i=0;_i<12;++_i) {array_push(_timers,alarm[_i]);alarm[_i]=-1;}
        var _values={};
        for(var _i=0;_i<array_length(_fields);++_i) {
            var _key=_fields[_i],_value=self[$ _key];
            if(!is_undefined(_value)) {_values[$ _key]=_value;self[$ _key]=-1;}
        }
        array_push(_records,{who:id,timers:_timers,values:_values,speed:speed,direction:direction,
            anim:image_speed,clock_scale:timescale,anim_sprite:sprite_index,was_frozen:self[$ "frozen"]??false,
            frame119:image_index,cinematic_advanced119:false});
        speed=0;image_speed=0;frozen=true;hm_portrait_frozen=true;
    }
    _intro.hm_portrait_records=_records;HMWorld.hm_portrait_active=_intro;
    _intro.hm_cinematic_focus119=_focus;
    // Explicitly retain the intro instance rather than relying on the
    // physical GML 'other' across the script/coroutine call boundary.
    with(Player) global.hm_camera_targets[index]=_intro;
}

function scrHMBossRestore104() {
    scrHMBossPresentationEnd115();
    var _records=self[$ "hm_portrait_records"]??[];
    for(var _i=0;_i<array_length(_records);++_i) {
        var _record=_records[_i];
        if(!instance_exists(_record.who)) continue;
        with(_record.who) {
            for(var _j=0;_j<12;++_j) alarm[_j]=_record.timers[_j];
            var _keys=variable_struct_get_names(_record.values);
            for(var _j=0;_j<array_length(_keys);++_j) self[$ _keys[_j]]=_record.values[$ _keys[_j]];
            speed=_record.speed*timescale/(_record[$ "clock_scale"]??timescale);direction=_record.direction;
            image_speed=_record.anim*scrHMClockAnimationRatio1117(_record[$ "anim_sprite"]??sprite_index,_record[$ "clock_scale"]??timescale,timescale);
            if((_record[$ "cinematic_advanced119"]??false) && sprite_index==_record.anim_sprite
                && sprite_index!=(self[$ "spr_idle"]??-1)) image_index=_record.frame119;
            frozen=_record.was_frozen;hm_portrait_frozen=false;
        }
    }
    hm_portrait_records=[];HMWorld.hm_portrait_active=noone;
    with(Player) {
        can_walk=true;can_pick=(race!=Race.BigDog);can_spec=true;can_swap=true;can_aim=true;
        if(variable_instance_exists(id,"_mask")) mask_index=_mask;
        if(variable_instance_exists(id,"_reload")) reload=_reload;
        if(variable_instance_exists(id,"_breload")) breload=_breload;
        global.hm_camera_targets[index]=id;
    }
}

function scrHMBossStep104() {
    var _advance=scrHMClockPresentationTicks1117();
    scrHMBossCinematicAdvance119(_advance);
    repeat(_advance) {
    scrHMBossNativeStep1116();
    if(bosssplat<2) bosssplat=min(2,bosssplat+.4);
    if(bossx>view_width*.60) bossx-=view_width/24;
    else if(bossx>=view_width*.33) bossx-=view_width/180;
    else {bossx-=view_width/6;letterind=max(0,letterind-1);}
    var _native_wait=variable_instance_exists(id,"hm_native_art1116") && hm_native_age1116<40;
    if((bossx<view_width*.33 && !_native_wait) || instance_exists(SpiralCont) || !instance_exists(Player)) {
        scrHMBossRestore104();
        if(fadedark==1) scrHMSoundPlay(sndBossIntroOut);
        instance_destroy();return;
    }
    }
}

function scrHMBossCinematicFocus119() {
    var _direct = self[$ "hm_cinematic_focus119"] ?? noone;
    var _kind = self[$ "hm_boss_kind115"] ?? "";
    if (_kind == "") return _direct;
    var _group = scrHMBossGroups115()[$ _kind];
    if (is_undefined(_group)) return _direct;
    if (self[$ "hm_boss_exit115"] ?? false) {
        var _exit = _group.exit;
        // Some bosses have a dedicated departure effect. Ordinary bosses use
        // the exact CorpseActive created by their native Destroy event.
        if (!is_undefined(_exit) && instance_exists(_exit.focus) && !instance_is(_exit.focus, Floor)) return _exit.focus;
        var _body = _group[$ "hm_defeat_visual119"] ?? noone;
        return instance_exists(_body) ? _body : _direct;
    }
    var _preferred = self[$ "hm_camera_actor119"] ?? _direct;
    return scrHMBossLiveFocus119(_group, _preferred);
}

function scrHMBossCinematicAdvance119(_ticks) {
    if (_ticks <= 0 || lockstep_stop || UberCont.paused) return;
    var _actor = scrHMBossCinematicFocus119();
    if (!instance_exists(_actor) || instance_is(_actor, Player)) return;
    // Separate death effects and corpses already run their own animation.
    // Leave those events in charge. Only advance a frozen actor's visual pose.
    if (!(_actor[$ "hm_portrait_frozen"] ?? false)) return;
    var _record = self[$ "hm_cinematic_record119"];
    if (is_undefined(_record) || _record.who != _actor) {
        _record = undefined;
        var _records = hm_portrait_records;
        for (var _i = 0; _i < array_length(_records); ++_i) {
            if (_records[_i].who == _actor) {
                _record = _records[_i];
                break;
            }
        }
        hm_cinematic_record119 = _record;
    }
    if (is_undefined(_record)) return;
    var _exit = self[$ "hm_boss_exit115"] ?? false;
    with (_actor) {
        // Captain's portrait uses a separate draw counter; advancing his
        // native Step would also release the combat gates and its alarms.
        if (object_index == Last && (self[$ "hm_chief1102"] ?? false) && sprite_exists(drawspr)) {
            var _draw_frames = sprite_get_number(drawspr);
            if (_draw_frames > 1) {
                var _next_draw = drawimg + 0.4 * _ticks;
                drawimg = drawspr == sprLastWarpIn || _exit
                    ? min(_next_draw, _draw_frames - 1) : _next_draw mod _draw_frames;
            }
            return;
        }
        if (_record.anim == 0 || sprite_index != _record.anim_sprite || image_number <= 1) return;
        var _unit = sprite_get_speed_type(sprite_index) == spritespeed_framespersecond
            ? 1 / 30 : 1 / max(0.001, _record.clock_scale);
        var _next = image_index + _ticks * _record.anim * sprite_get_speed(sprite_index) * _unit;
        image_index = _exit ? clamp(_next, 0, image_number - 1)
            : ((_next mod image_number) + image_number) mod image_number;
        _record.cinematic_advanced119 = true;
    }
}
