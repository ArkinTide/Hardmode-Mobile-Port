// Keep police escalation separate from the ordinary Loop1 enemy additions.
function scrHMPoliceLate1116() {
    return instance_exists(GameCont) && GameCont.loops>=3;
}

function scrHMPoliceKind1116() {
    if(scrHMPoliceLate1116() && random(1)<.5) return PopoFreak;
    return choose(Grunt,Inspector,Shielder,EliteGrunt,EliteInspector,EliteShielder);
}

function scrHMPoliceRevivalBlocked1116() {
    if(!scrHMEnabled() || scrHMPoliceLate1116()) return false;
    // Messenger revival has its own explicit lifecycle and runs first.
    instance_destroy(id,false);
    return true;
}

function scrHMTankNoRadiation1116() {
    return scrHMEnabled() && !scrHMPoliceLate1116()
        && (self[$ "name"]??"")=="IDPDTank";
}

function scrHMStageBanditCreate1116() {
    if(!scrHMEnabled() || !instance_exists(GameCont) || GameCont.loops<1
        || GameCont.area!=scrHMAreaResolve(1) || GameCont.subarea!=3
        || (variable_instance_get(GameCont,"hm_extra_pending")??false)) return;
    // Run after the real native Create has assigned its sprite and hit ID.
    // The room controller can run before WantBoss's asynchronous arrival.
    hm_arkintide_mod_gml_hm_stage_bandit_tick();
}

function scrHMSnowPopulation1116() {
    if(GameCont.loops<1 || !array_contains([1,scrHMAreaResolve("nightdesert"),scrHMAreaResolve("scorpionboss"),scrHMAreaResolve("jungle")],GameCont.area)) return;
    var _candidates=[];
    with(Floor) {
        var _px=x+16,_py=y+16;
        if(scrHMExtraPlayerDistance21103(_px,_py)<16384) continue;
        if(collision_circle(_px,_py,12,[Wall,InvisiWall,enemy,chestprop,CustomHitme],false,true)!=noone) continue;
        array_push(_candidates,id);
    }
    var _amount=min(array_length(_candidates),min(3,1+GameCont.loops div 3));
    repeat(_amount) {
        var _index=irandom(array_length(_candidates)-1),_tile=_candidates[_index];
        array_delete(_candidates,_index,1);
        if(!instance_exists(_tile)) continue;
        scrHMSpawnSnowBandit120(_tile.x+16,_tile.y+16);
    }
}

function scrHMSpawnSnowBandit120(_x,_y) {
    var _actor=hm_enemies_mod_gml_elitebandit_create(_x,_y,0);
    if(instance_exists(_actor)) with(_actor) {
        hm_snow_bandit1116=true;
        spr_idle=sprSnowBanditIdle;spr_walk=sprSnowBanditWalk;
        spr_hurt=sprSnowBanditHurt;spr_dead=sprSnowBanditDead;
        sprite_index=spr_idle;hitid=[sprSnowBanditIdle,"Bandit"];
        active=true;alrm1=30;
    }
}

function scrHMCursedHyperCrystal118() {
    // Native actors can change rooms only by regeneration. The extra wrapper
    // keeps its variant independently of arena and temporary object identity.
    return self[$ "hm_extra_cursed1116"] ?? (self[$ "hm_crystal_cursed118"] ?? false);
}

function scrHMHyperCrystalSprite118(_sprite) {
    if(!scrHMEnabled()) return _sprite;
    if(scrHMCursedHyperCrystal118()) {
        if(_sprite==sprHyperCrystalIdle) return sprHM_areas_cavesinv_area_62;
        if(_sprite==sprHyperCrystalHurt) return sprHM_areas_cavesinv_area_63;
    } else {
        // The cursed area's palette normally replaces the global sprites.
        // Ordinary extra crystals retain their own ordinary art in that area.
        if(_sprite==sprHyperCrystalIdle || _sprite==sprHyperCrystalHurt)
            return global.hm_sprite_backups[$ string(_sprite)]??_sprite;
    }
    return _sprite;
}

function scrHMHyperCrystalShadow118() {
    var _body=scrHMHyperCrystalSprite118(sprHyperCrystalIdle);
    var _foot=sprite_get_bbox_bottom(_body)-sprite_get_yoffset(_body);
    // The visible pixels in shd64 begin below the sprite origin.
    spr_shadow=shd64;spr_shadow_x=0;
    spr_shadow_y=_foot-(sprite_get_bbox_top(shd64)-sprite_get_yoffset(shd64));
}

function scrHMExtraCrystalIdentity1116() {
    if((self[$ "hm_extra_native"]??noone)!=HyperCrystal) return;
    if(is_undefined(self[$ "hm_extra_cursed1116"]))
        hm_extra_cursed1116=(self[$ "hm_extra_kind"]??"")=="cursedcrystal";
    hm_extra_kind=hm_extra_cursed1116?"cursedcrystal":"crystal";
    hm_extra=true;
    scrHMHyperCrystalShadow118();
    hitid=hm_extra_cursed1116?[sprHM_areas_cavesinv_area_62,"CURSED HYPER CRYSTAL"]:HitId.HyperCrystal;
}

function scrHMExtraCrystalChild1116() {
    var _cursed=scrHMEnabled()?scrHMCursedHyperCrystal118():GameCont.area==area_cursed_caves;
    return _cursed?choose(InvLaserCrystal,InvLaserCrystal,InvLaserCrystal,LightningCrystal):LaserCrystal;
}

function scrHMCursedCrystalMove118(_angle,_distance,_effect) {
    var _new_x=x+lengthdir_x(_distance,_angle),_new_y=y+lengthdir_y(_distance,_angle);
    if(!hm_arkintide_mod_gml_hm_extra_fit("cursedcrystal",_new_x,_new_y)) return false;
    x=_new_x;y=_new_y;xprevious=x;yprevious=y;
    hm_extra_last_blink1115=current_frame;
    if(_effect>0) with(instance_create(x,y,PortalClear)) {
        image_xscale=_effect;image_yscale=_effect;
    }
    return true;
}

// Use the same authored rolls and attack state for the stage and extra boss.
function scrHMCursedCrystalAura119() {
    if (hp <= 0 || !scrHMCursedHyperCrystal118()) return;
    var _depth = depth;
    repeat (random(20)) with (instance_create(x + random_range(-32, 32), y + random_range(-32, 32), Curse)) {
        if (random(3) < 1) depth = _depth - 1;
        image_speed = choose(random_range(0.1, 1), 0.4, 0.4, 0.4, 0.4) * timescale;
        if (random(10) < 1) sprite_index = sprCaveSparkle;
    }
}

function scrHMCursedCrystalStep118() {
    if(hp<=0 || !scrHMCursedHyperCrystal118()) return;
    canfly=true;
    if(!instance_exists(target)) return;
    var _angle=point_direction(x,y,target.x,target.y);
    var _distance=point_distance(x,y,target.x,target.y);
    if(random(45)<1) {
        scrHMCursedCrystalMove118(_angle+choose(-90,90)+random_range(-30,30),64,1);
    } else if(random(100)<1) {
        var _dx=random_range(-16,16),_dy=random_range(-16,16);
        scrHMCursedCrystalMove118(point_direction(0,0,_dx,_dy),point_distance(0,0,_dx,_dy),0);
    } else if(random(15)<1 && _distance>view_width-32) {
        if(scrHMCursedCrystalMove118(_angle,_distance*.5,1)) direction=_angle;
    }
    if(random(200)<1 && _distance>64 && scrHMCursedCrystalMove118(_angle,_distance*2,2)) {
        alarm[1]=1;
        if(self[$ "hm_extra"]??false) hm_extra_alarms[1]=1;
        wantdist=26;
    }
    fastspin=choose(0,0,0,1,3,50,10);
}

// Runtime-imported death sprites use frames/second, while native sprites
// use frames/game-frame. Keep both at the original twelve subimages/second;
// applying timescale twice to imported sprites halves their speed at 60 Hz.
function scrHMDeathAnimationSpeed1116(_sprite) {
    if(!sprite_exists(_sprite)) return 0;
    var _speed=sprite_get_speed(_sprite);
    if(_speed<=0) return 0;
    if(sprite_get_speed_type(_sprite)==spritespeed_framespersecond) return 12/_speed;
    return .4*timescale/_speed;
}

function scrHMExtraCorpse1116(_owner) {
    if(!scrHMEnabled() || !instance_exists(_owner) || !(_owner[$ "hm_extra"]??false)) return;
    hm_extra=true;hm_extra_kind=_owner[$ "hm_extra_kind"]??"";
    hm_extra_death_owner1116=_owner;
    hm_no_revive109=true;
    music=1;
    // The corpse is a new animation, independent of the boss's last idle,
    // hurt or attack frame. Explicitly preserve all frames of the death art.
    image_index=0;image_speed=scrHMDeathAnimationSpeed1116(sprite_index);
    hm_extra_death_frames1116=image_number;
    hm_extra_death_started1116=HMWorld.logic_serial;
    hm_extra_animend_count1116=0;
}

function scrHMExtraDeathVisual1116() {
    if(!(self[$ "hm_extra"]??false) || (self[$ "hm_extra_death_visual1116"]??false)) return;
    hm_extra_death_visual1116=true;
    switch(self[$ "hm_extra_kind"]??"") {
        case "mom":
            // The native mother explodes after her dying animation; a plain
            // duplicated corpse sprite skips that actual transition object.
            corpse=false;
            with(instance_create(x,y,FrogQueenDeath)) {
                hm_extra=true;hm_extra_kind="mom";music=1;
                image_xscale=other.right;hitid=other.hitid;team=other.team;
            }
            break;
        case "dog":
            corpse=false;
            with(instance_create(x,y,BigDogExplo)) {hm_extra=true;hm_extra_kind="dog";}
            break;
        case "bubble":scrHMOasisBossDeath();break;
        case "rogue":
            // Keep the Messenger's actual IDPD death blast, while the normal
            // corpse route below supplies its animated art without revival.
            with(instance_create(x,y,PopoExplosion)) {
                hm_extra=true;hm_extra_kind="rogue";
                scrHMMessengerTagExplosion1103(other.id);
            }
            break;
        case "bird":
            repeat(32) with(instance_create(x,y,Feather)) {
                sprite_index=sprRavenFeather;direction=random(360);speed=(3+random(6))*timescale;
            }
            break;
    }
}

// Native boss art and the existing camera pan now share one live controller.
// This keeps the world visible behind the portrait instead of covering a
// moving camera with a paused screenshot, and freezes combat only once.
function scrHMBossNativeRequest1116(_index) {
    if(!scrHMEnabled() || !instance_exists(HMWorld) || !instance_exists(Player)) return false;
    if(instance_exists(CoopController)) return true;
    var _source=id,_kind=scrHMBossGroupKind115(_source);
    if(_kind=="") {
        var _expected=["bandit","dog","hunter","throne","throne2","mother","crystal","tech","chief","crystal","yv"];
        if(_index<0 || _index>=array_length(_expected)) return false;
        _kind=_expected[_index];_source=noone;
        var _nearest=1000000000000,_cx=x,_cy=y;
        with(enemy) if(scrHMBossGroupKind115(id)==_kind && hp>0) {
            var _d=sqr(x-_cx)+sqr(y-_cy);
            if(_d<_nearest) {_nearest=_d;_source=id;}
        }
        if(!instance_exists(_source)) return false;
    }
    var _group=scrHMBossGroupRegister115(_source);
    if(is_undefined(_group)) return true;
    if(_group.entry_done) {
        // Native alarms can request their art after a custom entry pan has
        // already begun. Join that same live controller instead of losing
        // the art or starting a second camera. Repeated alarms never restart it.
        var _active=HMWorld.hm_portrait_active;
        if(UberCont.opt_bossintro && instance_exists(_active)
            && (_active[$ "hm_boss_kind115"]??"")==_kind
            && !(_active[$ "hm_boss_exit115"]??false)
            && !variable_instance_exists(_active,"hm_native_art1116"))
            scrHMBossNativeAttach1116(_active,_index);
        return true;
    }
    if(UberCont.opt_bossintro) _group.native_art1116=_index;
    if(is_undefined(_group.entry))
        _group.entry={title:"",back:mskNone,portrait:mskNone,front:mskNone,focus:_source,height:0};
    scrHMBossGroupTick115();
    return true;
}

function scrHMBossGroupDeath1116() {
    if(!scrHMEnabled() || !instance_exists(HMWorld) || !instance_exists(GameCont)) return;
    var _kind=scrHMBossGroupKind115(id);
    if(_kind=="") return;
    var _group=scrHMBossGroupReserve115(_kind);
    // Destroy can run after a teleport, a charge, or the last native Step.
    // Preserve that exact final position before the actor ID is invalidated.
    _group.x=x;_group.y=y;
    _group.death_x1116=x;_group.death_y1116=y;
    _group.hm_defeat_visual119=noone;
    return _group;
}

function scrHMBossNativeAttach1116(_intro,_index) {
    if(!instance_exists(_intro)) return;
    _intro.hm_native_art1116=_index;
    _intro.hm_native_age1116=0;
    _intro.hm_native_x1116=320;
    _intro.hm_native_name_x1116=0;
    _intro.hm_native_splat1116=0;
    _intro.hm_native_start1116=HMWorld.logic_serial;
    if(!variable_instance_exists(_intro,"hm_camera_start1116"))
        _intro.hm_camera_start1116=HMWorld.logic_serial;
    _intro.hm_native_drawn1116=false;
    _intro.fadedark=0;
    scrHMSoundPlay(sndBossIntroIn);
}

function scrHMBossNativeStep1116() {
    if(!variable_instance_exists(id,"hm_native_art1116")) return;
    hm_native_age1116++;
    if(hm_native_x1116>20 || hm_native_x1116<5) hm_native_x1116-=60;
    else hm_native_x1116-=.5;
    if(hm_native_x1116<20) {
        hm_native_splat1116=min(3,hm_native_splat1116+1);
        hm_native_name_x1116+=hm_native_x1116<5?20:.5;
    }
    if(hm_native_age1116==40) scrHMSoundPlay(sndBossIntroOut);
}

function scrHMBossNativeDraw1116() {
    if(!variable_instance_exists(id,"hm_native_art1116") || hm_native_age1116>=40) return;
    hm_native_drawn1116=true;
    var _boss=hm_native_art1116,_x=hm_native_x1116,_center=view_width*.5;
    var _color=draw_get_color(),_alpha=draw_get_alpha();
    draw_set_color(c_black);draw_set_alpha(.7);
    draw_rectangle(0,0,view_width,view_height,false);
    draw_set_alpha(1);draw_set_color(c_white);
    scrHMDrawBossLetterbox(3);
    if(!array_contains([4,6,9,7,8],_boss)) draw_sprite(sprBossIntroBackLayer,_boss,_center+_x*1.6,0);
    draw_sprite(sprBossIntro,_boss,_center+_x,0);
    if(array_contains([4,6,9,7,8],_boss)) draw_sprite(sprBossIntroBackLayer,_boss,_center+_x*.5,0);
    if(_x<20) {
        draw_sprite(sprBossNameSplat,hm_native_splat1116,_center,view_height*.5);
        if(scrHMChinese()) {
            hm_native_title1117=scrHMBossNativeTitle1117(_boss,self[$ "hm_boss_kind115"]??"");
            scrHMBossPortraitTitleDraw1117(_center+hm_native_name_x1116,view_height*.5-10,hm_native_title1117);
        } else {
            draw_sprite_ext(sprBossName,_boss,_center+1+hm_native_name_x1116,view_height*.5+1,1,1,0,c_black,1);
            draw_sprite(sprBossName,_boss,_center+hm_native_name_x1116,view_height*.5);
        }
    }
    draw_set_color(_color);draw_set_alpha(_alpha);
}

// Presentation strings are translated here, after boss identity and AI lookup.
// The large portrait sprites retain their original artwork in every language.
function scrHMBossPortraitLabel1117(_title) {
    var _key=string_upper(string_replace_all(string(_title),"#"," "));
    if(_key=="THE THRONE") _key="THE NUCLEAR THRONE";
    if(array_contains(["YV","Y.V","Y.V."],_key)) return "Y.V";
    return scrHMChinese()?scrHMLocalize(_key):_title;
}
function scrHMBossNativeTitle1117(_index,_kind) {
    var _titles=["BIG BANDIT","BIG DOG","LIL' HUNTER","THE NUCLEAR THRONE","THRONE II",
        "MOM","HYPER CRYSTAL","TECHNOMANCER","CAPTAIN","CURSED HYPER CRYSTAL","Y.V"];
    if(_index<0 || _index>=array_length(_titles)) return "";
    if(_index==10 && _kind=="gungod") return scrHMBossPortraitLabel1117("DA GUN GOD");
    return scrHMBossPortraitLabel1117(_titles[_index]);
}
function scrHMBossPortraitLayout1117(_title,_width=170) {
    var _previous=draw_get_font();draw_set_font(fntCJK);
    var _label=scrHMBossPortraitLabel1117(_title);
    var _w=max(1,font_get_string_width(_label)),_h=max(1,font_get_string_height(_label));
    var _scale=min(1.5,_width/_w,20/_h),_offset=font_get_height_diff()*_scale;
    draw_set_font(_previous);
    return {label:_label,font:fntCJK,scale:_scale,offset:_offset,width:_w*_scale,height:_h*_scale};
}
function scrHMBossPortraitTitleDraw1117(_x,_top,_title) {
    var _font=draw_get_font(),_color=draw_get_color(),_alpha=draw_get_alpha();
    var _ha=draw_get_halign(),_va=draw_get_valign();
    draw_set_halign(fa_center);draw_set_valign(fa_top);
    var _layout=scrHMBossPortraitLayout1117(_title),_y=floor(_top-_layout.offset);
    draw_set_font(_layout.font);draw_set_alpha(1);draw_set_color(c_black);
    draw_text_transformed(round(_x)+1,_y+1,_layout.label,_layout.scale,_layout.scale,0);
    draw_set_color(c_white);
    draw_text_transformed(round(_x),_y,_layout.label,_layout.scale,_layout.scale,0);
    draw_set_font(_font);draw_set_color(_color);draw_set_alpha(_alpha);
    draw_set_halign(_ha);draw_set_valign(_va);
    return _layout.label;
}

// The original Last Wish excavation and the guaranteed final-cave entrance
// share one usable flower. Removing duplicates never changes any Floor or
// FloorExplo created by the original excavation's jungle-floor painting.
function scrHMJungleFlowerRoom1117() {
    return scrHMEnabled() && instance_exists(GameCont) && GameCont.subarea==3
        && array_contains([scrHMAreaResolve("caves"),scrHMAreaResolve("cavesinv")],GameCont.area);
}
function scrHMJungleFlowerSingleton1117() {
    if(!scrHMJungleFlowerRoom1117()) return noone;
    var _keep=noone,_progress=-1,_actors=[];
    with(CustomHitme) if(name=="   feed") {
        array_push(_actors,id);
        var _p=fed+((driver!=-1)?100:0);
        if(_p>_progress || (_p==_progress && id<_keep)) {_keep=id;_progress=_p;}
    }
    for(var _i=0;_i<array_length(_actors);++_i)
        if(_actors[_i]!=_keep) instance_destroy(_actors[_i],false);
    if(instance_exists(_keep)) scrHMJungleFlowerFloor1117(_keep);
    return _keep;
}
function scrHMJungleFlowerPending1117() {
    if(!scrHMJungleFlowerRoom1117()) return false;
    var _pending=false;
    with(CustomObject) if(on_step==scrHMScriptRef(hm_props_mod_gml_cave_step)) {_pending=true;break;}
    return _pending;
}

function scrHMJungleFlowerFloor1117(_actor) {
    if(!instance_exists(_actor) || !scrHMJungleFlowerRoom1117()
        || (_actor[$ "hm_flower_floor1117"]??false)) return;
    _actor.hm_flower_floor1117=true;
    var _cx=_actor.x,_cy=_actor.y;
    // Paint existing geometry only, including the unconditional entrance.
    with(Floor) if(point_distance(x+16,y+16,_cx,_cy)<52) sprite_index=sprFloor105;
    with(FloorExplo) if(point_distance(x+8,y+8,_cx,_cy)<52) sprite_index=sprFloor105;
}
