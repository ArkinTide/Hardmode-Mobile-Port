// Multi-frame tests execute the real native generation, AI and draw events.
// They are explicitly selected, isolated from real saves, and never ship as
// a replacement for the normal player's run.
function scrHMGameplayErrorInit() {
    if(os_type!=os_windows) return;
    var _enabled=false;
    for(var _i=1;_i<=parameter_count();++_i) {
        var _arg=parameter_string(_i);
        if(string_pos("--hardmode-",_arg)==1 && string_pos("-tests",_arg)>0) _enabled=true;
    }
    if(file_exists(game_directory+"live112.marker")) _enabled=true;
    if(!_enabled) return;
    if(instance_exists(UberCont)) UberCont.opt_volume=0;
    audio_master_gain(0);
    exception_unhandled_handler(function(_error) {
        show_debug_message("HARDMODE GAMEPLAY FAILED "+_error.longMessage);
        global.hm_enabled=false;global.hm_tasks=[];
        game_end();return "";
    });
}
function scrHMGameplayTests() {
    if(os_type!=os_windows) return false;
    var _enabled=false,_scenario="1,1,0,30";
    for(var _i=1;_i<=parameter_count();++_i) {
        var _arg=parameter_string(_i);
        if(_arg=="--hardmode-gameplay-tests") _enabled=true;
        if(string_pos("--hardmode-scenario=",_arg)==1) _scenario=string_delete(_arg,1,20);
    }
    if(file_exists(game_directory+"live112.marker")) {_enabled=true;_scenario="1,1,0,60,18000,42,live112";}
    if(!_enabled) return false;
    scrHMGameplayErrorInit();
    UberCont.dont_save=true;
    save_set_value("game","tutorial",false);
    save_set_value("etc","disclaimer",true);
    save_set_value("options","autopause",false);
    save_set_value("options","fullscreen",false);
    UberCont.opt_autopause=false;
    var _parts=string_split(_scenario,",");
    if(array_length(_parts)>6 && _parts[6]=="yvunlock") {
        scr_race_set_unlocked(Race.Venuz,false);
        save_set_value("achievement",string(Achievement.Y_V_UNLOCKED),false);
        UberCont.custom=array_length(_parts)>7 && _parts[7]=="custom";
        if(UberCont.custom) UberCont.custom_options=new CustomModeOptions("Y.V. unlock regression");
    }
    if(array_length(_parts)>7 && _parts[7]!="custom") {
        scrLanguageSet(_parts[7]);UberCont.opt_language=_parts[7];
    }
    var _rate=real(_parts[3]);
    save_set_value("options","framerate",_rate);
    save_set_value("visual","hm_autoframerate",false);
    UberCont.opt_framerate=_rate;UberCont.opt_hm_autoframerate=false;
    game_set_speed(_rate,gamespeed_fps);global.time_scale=30/_rate;
    if(!instance_exists(GameCont)) instance_create(0,0,GameCont);
    var _first=ord(string_char_at(_parts[0],1));
    GameCont.area=scrHMAreaResolve((_first>=48&&_first<=57)?real(_parts[0]):_parts[0]);
    GameCont.subarea=real(_parts[1]);GameCont.loops=real(_parts[2]);
    GameCont.hard=10;GameCont.can_advance_stage=false;
    if(array_length(_parts)>6 && _parts[6]=="goto106") GameCont.hard=0;
    GameCont.maxsubarea=scrAreaGetMaxSubarea(GameCont.area);
    GameCont.finalsubarea=(GameCont.subarea==GameCont.maxsubarea);
    if(!instance_exists(BackCont)) instance_create(0,0,BackCont);
    if(!instance_exists(TopCont)) instance_create(0,0,TopCont);
    if(!instance_exists(MusCont)) instance_create(0,0,MusCont);
    var _player=scrPlayerCreate(0,(array_length(_parts)>6&&_parts[6]=="venusyc109")?Race.Cuz:Race.Fish,0);
    _player.wep=wep_revolver;_player.bwep=wep_shotgun;
    _player.hp=100000;_player.max_hp=100000;
    scrHMRunStart();
    var _test=instance_create(0,0,HMGameplayTest);
    _test.scenario=_scenario;_test.rate=_rate;_test.player=_player;
    _test.age=0;_test.ready_age=-1;_test.ticks=0;
    _test.generation_frames=0;_test.empty_frames=0;
    _test.last_floors=0;_test.last_enemies=0;
    _test.goal_ticks=(array_length(_parts)>4)?real(_parts[4]):180;
    _test.mode=(array_length(_parts)>6)?_parts[6]:"idle";
    _test.checks=0;_test.shots=0;_test.weapon_index=-1;
    _test.room_ticks=0;_test.route_rooms=0;_test.transition_wait=0;
    _test.persistent=true;
    if(array_length(_parts)>5) random_set_seed(real(_parts[5]));
    // Use the actual gameplay room so native camera, HUD, population and
    // transitions run under the same conditions as a player's session.
    room_goto(romGame);
    instance_destroy();
    return true;
}

function scrHMGameplayTestStep() {
    age++;
    if(instance_exists(player)) {player.hp=100000;player.max_hp=100000;}
    if(instance_exists(GenCont)) {
        if(++generation_frames>rate*30) throw "Generation exceeds 30 seconds: "+scenario;
        return;
    }
    generation_frames=0;
    if(instance_number(Floor)<5) {
        if(++empty_frames>rate*30) throw "No generated floors: "+scenario;
        return;
    }
    empty_frames=0;
    if(ready_age<0) {
        ready_age=age;last_floors=instance_number(Floor);last_enemies=instance_number(enemy);
        if(last_floors<5) throw "No generated floors: "+scenario;
        show_debug_message("HARDMODE GAMEPLAY GENERATED "+scenario+" floors="+string(last_floors)+" enemies="+string(last_enemies));
        var _actors=[];
        with(CustomEnemy) array_push(_actors,[name,hp,x,y]);
        show_debug_message("HARDMODE GENERATED ACTORS "+json_stringify(_actors));
        if(GameCont.area==scrHMAreaResolve("throne")) {
            var _thrones=[];with(NothingInactive) array_push(_thrones,[x,y,image_alpha,visible,distance_to_object(Floor)]);
            show_debug_message("HARDMODE GENERATED THRONES "+json_stringify(_thrones));
        }
    }
    if(HMWorld.logic_tick) {
        ticks++;
        scrHMGameplayProgression118();
        if(string_pos("audit122",mode)==1) scrHMAudit122();
        if(string_pos("sync",mode)==1) scrHMGameplaySync1100();
        if(string_pos("sync111",mode)==1) scrHMGameplay1101();
        if(string_pos("sync112",mode)==1) scrHMGameplay1102();
        if(mode=="sync113chiefspacing") scrHMGameplayChiefSpacing1103();
        scrHMGameplayRoutes1104();
        scrHMGameplayPolicy1116();
        scrHMGameplayRuntime1116();
        scrHMGameplayControl1108();
        scrHMGameplayRoot1115();
        scrHMGameplayPerformance1105();
        scrHMGameplayRocket1115();
        scrHMGameplayExtra1115();
        scrHMGameplayBoss1116();
        scrHMGameplayUI1104();
        scrHMGameplayHunter1104();
        if(string_pos("sync114",mode)==1) scrHMGameplay1104World();
        scrHMGameplayFollowupWalls1103();
        if(mode=="followup113allareas") scrHMGameplayFollowupAllAreas1103();
        if(mode=="profile106") scrHMGameplayWaterIndex113();
        if(string_pos("sync113",mode)==1) scrHMGameplayFrog1103();
        if(string_pos("sync113",mode)==1) scrHMGameplay1103Bosses();
        if(string_pos("sync113",mode)==1) scrHMGameplayPerformance1103();
        
        if(string_pos("sync113",mode)==1) scrHMGameplayRoutes1103();
        if(string_pos("sync113",mode)==1) scrHMGameplaySpawn1103();
        if(string_pos("sync113",mode)==1) scrHMGameplayUltra1103();
        if(string_pos("sync113",mode)==1) scrHMGameplayChest1103();
        room_ticks++;
        if(mode=="live112" || string_pos("112",mode)>0) scrHMGameplayRepairs112();
        if(mode=="windows110") scrHMGameplayWindows110();
        if(string_pos("110",mode)>0) scrHMGameplayRepairs110();
        if(string_pos("111",mode)>0) scrHMGameplayRepairs111();
        if(mode=="weapons") scrHMGameplayWeapons();
        if(mode=="maggot") scrHMGameplayMaggot();
        if(array_contains(["stale","frog","portal","scorpion","crowd","visual","fog","bandit","banditmelee"],mode)) scrHMGameplayRepairs102();
        if(mode=="save" || mode=="continue") scrHMGameplaySave();
        if(mode=="mobile123") scrHMGameplayMobile123();
        if(mode=="assassin31") scrHMGameplayAssassin31();
        if(mode=="boss") scrHMGameplayBoss();
        if(mode=="titank") scrHMGameplayTitank();
        if(mode=="igotgunz121" && ticks==10) { scrHMCheckIGotGunzChinese121(); scrHMGameplayIGotGunz121(); }
        if(string_pos("b121",mode)==1) scrHMB121Checks();
        if(mode=="throne") scrHMGameplayThrone();
        if(mode=="hq") scrHMGameplayHQ();
        if(mode=="guardian" || mode=="throne2") scrHMGameplaySpecialBoss();
        if(mode=="ui") scrHMGameplayUI();
        if(mode=="route") scrHMGameplayRoute();
        if(string_pos("103",mode)>0) scrHMGameplayRepairs103();
        if(string_pos("104",mode)>0) scrHMGameplayRepairs104();
        if(string_pos("105",mode)>0) scrHMGameplayRepairs105();
        if(string_pos("106",mode)>0) scrHMGameplayRepairs106();
        if(string_pos("107",mode)>0) scrHMGameplayRepairs107();
        if(string_pos("108",mode)>0) scrHMGameplayRepairs108();
        if(string_pos("109",mode)>0) scrHMGameplayRepairs109();
        if(mode=="venus106" || mode=="venussecrets106" || mode=="venusyc109") scrHMGameplayVenus106();
        if(ticks==120 && surface_exists(application_surface)) {
            surface_save(application_surface,game_directory+"gameplay.png");
        }
        if(mode=="ui" && ticks==60 && surface_exists(application_surface)) {
            surface_save(application_surface,game_directory+"settings.png");
        }
        if(mode=="continue" && ticks==140) {
            scrHMGameplayCheck(GameCont.area==saved_area&&GameCont.subarea==saved_subarea,"regeneration retains continued custom area");
            scrHMGameplayCheck(player.wep==saved_wep&&player.bwep==saved_bwep,"regeneration retains continued custom loadout");
            scrHMGameplayCheck(player.can_walk&&player.can_pick,"continued controls remain usable");
            scrHMGameplayCheck(audio_exists(MusCont.song)&&audio_is_playing(MusCont.song),"disk continue restarts custom room music");
        }
    }
    if(mode=="topgap29" && ticks==8) {
        // Level-up and debug travel leave GameCont alive while TopCont is absent.
        var _old=GameCont.area,_sub=GameCont.subarea,_top=instance_find(TopCont,0);
        scrHMGameplayCheck(instance_exists(_top),"room renderer exists");
        instance_deactivate_object(TopCont);
        scrHMGameplayCheck(!instance_exists(TopCont),"transition has no renderer");
        var _areas=[scrHMAreaResolve("HQ"),106];
        for(var _i=0;_i<2;_i++) {
            GameCont.area=_areas[_i]; GameCont.subarea=_i==0?1:5;
            with(HMWorld) hm_maincode_mod_gml_step();
            scrHMGameplayCheck(GameCont.subarea==(_i==0?1:5),"transition preserves HQ destination");
        }
        instance_activate_object(TopCont);
        GameCont.area=_old;GameCont.subarea=_sub;
    }
    if(mode=="topgap29" && ticks==12) {
        scrHMGameplayCheck(instance_exists(TopCont),"renderer returns");
        TopCont.darkness=GameCont.loops<3;
        with(HMWorld) hm_maincode_mod_gml_step();
        scrHMGameplayCheck(TopCont.darkness==(GameCont.loops>=3),"HQ lighting follows loop after transition");
    }
    if(ticks>=goal_ticks) {
        if(mode=="iosaspect29") {
            var _phone=scr_display_landscape_aspect_ratio(2532,1170);
            var _view_width=floor(game_screen_height*_phone);
            scrHMGameplayCheck(_view_width+(_view_width mod 2)==520,"landscape iPhone uses a 520 by 240 viewport");
            scrHMGameplayCheck(scr_display_landscape_aspect_ratio(1170,2532)==_phone,"portrait startup dimensions give the same landscape view");
            scrHMGameplayCheck(scr_display_landscape_aspect_ratio(1536,2048)==4/3,"iPad 4:3 proportions are preserved");
            scrHMGameplayCheck(scr_display_landscape_aspect_ratio(0,0)==game_screen_width/game_screen_height,"unavailable dimensions have a safe default");
        }
        if(mode=="yvunlock") {
            scrHMGameplayCheck(scrHMUnlockArea(scrHMAreaResolve("venuz"),0)!=area_mansion,"Y.V. stays locked during the golden car transition");
            scrHMGameplayCheck(scrHMVanillaLoopArea111(scrHMAreaResolve("venuz"))==scrHMAreaResolve("venuz"),"unlock translation leaves the Venus loop spawn lookup unchanged");
            var _should_unlock=GameCont.area==scrHMAreaResolve("venuz") && !scrGameIsCustomMode();
            scrHMGameplayCheck(scr_race_is_unlocked(Race.Venuz)==_should_unlock,"Y.V. unlocks on Venus in a normal run only");
            scrHMGameplayCheck(scrAchievementIsUnlocked(Achievement.Y_V_UNLOCKED)==_should_unlock,"Y.V. achievement matches the character unlock");
            if(!_should_unlock) scrSave();
            var _saved=json_parse(file_read(game_directory+"NuclearThrone.sav"));
            scrHMGameplayCheck(_saved[$ "cgot_"+string(Race.Venuz)]==_should_unlock,"Y.V. unlock is written to the save");
        }
        show_debug_message("HARDMODE GAMEPLAY RESULT "+json_stringify({status:"PASS",scenario:scenario,
            ticks:ticks,floors:last_floors,enemies:last_enemies,remaining:instance_number(enemy),
            custom_actors:instance_number(CustomEnemy),tasks:array_length(global.hm_tasks),checks:checks,shots:shots,rooms:route_rooms}));
        global.hm_enabled=false;global.hm_tasks=[];game_end();
    }
}

function scrHMGameplayRoomStart() {
    if(!array_contains(["jungleentry112","route","route103","boss","titank","continue","goto103","venus106","venussecrets106","ice107","throneroute109","vault110","music112","sync112exit","sync113vault"],self[$ "mode"])) return;
    ready_age=-1;room_ticks=0;route_rooms++;transition_wait=0;
    show_debug_message("HARDMODE ROUTE ROOM "+string(route_rooms)+" "+string(GameCont.area)+","+string(GameCont.subarea));
    if(mode=="titank" && ticks>900) {
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("city")&&GameCont.subarea==4,"Titank exit actually reaches city 5-4");
        titank_exit_reached=true;
    }
}

function scrHMGameplayRoute() {
    if(room_ticks==120) {
        scrHMGameplayCheck(instance_exists(player),"player persists across transition");
        scrHMGameplayCheck(sprite_exists(scrHMAssetIndex("sprFloor"+string(GameCont.area))),"new area's floor is valid");
        GameCont.skillpoints=0;GameCont.ultrapoints=0;GameCont.crownpoints=0;
        // Exercise real room-end/room-start and generation. Separate boss
        // cases verify death/portal effects without skipping those events.
        GameCont.can_advance_stage=true;GameCont.is_level_ended=true;
        room_restart();
    }
}

function scrHMGameplayIGotGunz121() {
    var _weapon = global.hm_weapon_ids[$ "golden blaster"];
    scrHMGameplayCheck(scr_weapon_is_valid(_weapon) && scr_weapon_is_golden(_weapon),
        "IGOTGUNZ golden weapon is registered as a golden weapon");
    var _stable = scrHMIGotGunzWeaponKey121(_weapon),
        _race = player.race,
        _old_stored = UberCont.cwep[_race],
        _old_start = save_get_value("cswep", _race, scrRaceGetStarterWeapon(_race)),
        _old_stored_key = save_get_value("hm_cwep", _race, ""),
        _old_start_key = save_get_value("hm_cswep", _race, ""),
        _old_toggle = UberCont.opt_hm_igotgunz,
        _old_primary = player.wep,
        _old_secondary = player.bwep;
    scr_loadout_race_set_stored_weapon(_race, _weapon);
    scr_loadout_race_set_start_weapon(_race, _weapon);
    UberCont.opt_hm_igotgunz = false;
    scrHMIGotGunzSyncSaved121();
    scrHMGameplayCheck(scr_loadout_race_get_stored_weapon(_race) == wep_golden_revolver,
        "disabled IGOTGUNZ stored gold weapon displays Golden Revolver");
    scrHMGameplayCheck(scr_loadout_race_get_start_weapon(_race) == wep_golden_revolver,
        "disabled IGOTGUNZ starting weapon displays Golden Revolver");
    scrHMGameplayCheck(UberCont.cwep[_race] == wep_golden_revolver
        && save_get_value("cwep", _race, -1) == wep_golden_revolver
        && save_get_value("hm_cwep", _race, "") == _stable
        && save_get_value("hm_cswep", _race, "") == _stable,
        "fallback keeps the original saved weapon and stable identity");
    scr_loadout_race_set_stored_weapon(_race, wep_golden_revolver);
    scrHMGameplayCheck(UberCont.cwep[_race] == wep_golden_revolver
        && save_get_value("cswep", _race, -1) == wep_golden_revolver
        && save_get_value("hm_cwep", _race, "") == _stable
        && save_get_value("hm_cswep", _race, "") == _stable,
        "saving the disabled fallback keeps the original weapon recoverable");
    // Pass through the same map serialization and options update as a cold boot.
    var _original_map=UberCont.saveData;
    save_set_value("game","hm_igotgunz",false);
    UberCont.saveData=json_decode(json_encode(_original_map));
    UberCont.cwep[_race]=save_get_value("cwep",_race,0);
    scrOptionsUpdate();
    scrHMGameplayCheck(!scrHMIGotGunzEnabled121() && UberCont.cwep[_race]==wep_golden_revolver
        && save_get_value("hm_cswep",_race,"")==_stable,"disabled save survives a JSON round trip");
    save_set_value("game","hm_igotgunz",true);
    scrOptionsUpdate();
    scrHMGameplayCheck(scr_loadout_race_get_stored_weapon(_race) == _weapon
        && scr_loadout_race_get_start_weapon(_race) == _weapon
        && UberCont.cwep[_race] == _weapon
        && save_get_value("cswep", _race, -1) == _weapon,
        "reenabling IGOTGUNZ restores the original saved golden weapon");
    ds_map_destroy(UberCont.saveData);
    UberCont.saveData=_original_map;
    save_set_value("game","hm_igotgunz",_old_toggle);
    player.wep = _weapon;
    player.bwep = _weapon;
    UberCont.opt_hm_igotgunz = false;
    with(player) scrHMIGotGunzApplyPlayer121();
    scrHMGameplayCheck(player.wep == wep_golden_revolver && player.bwep == wep_golden_revolver,
        "equipped IGOTGUNZ weapons safely fall back while disabled");
    UberCont.opt_hm_igotgunz = true;
    with(player) scrHMIGotGunzApplyPlayer121();
    scrHMGameplayCheck(player.wep == _weapon && player.bwep == _weapon,
        "reenabling IGOTGUNZ restores both equipped weapon slots");
    var _tested=0;
    for(var _id121=1;_id121<=maxwep;_id121++) if(scrHMIGotGunzWeapon121(_id121) && scr_weapon_is_golden(_id121)) {
        scr_loadout_race_set_stored_weapon(_race,_id121);
        UberCont.opt_hm_igotgunz=false;
        scrHMIGotGunzSyncSaved121();
        scrHMGameplayCheck(scr_loadout_race_get_stored_weapon(_race)==wep_golden_revolver && scr_loadout_race_get_start_weapon(_race)==wep_golden_revolver,"disabled gold "+string(_id121));
        UberCont.opt_hm_igotgunz=true;
        scrHMIGotGunzSyncSaved121();
        scrHMGameplayCheck(UberCont.cwep[_race]==_id121 && scr_loadout_race_get_start_weapon(_race)==_id121,"restored gold "+string(_id121));
        _tested++;
    }
    scrHMGameplayCheck(_tested==11,"all eleven golden weapons round-trip");
    player.wep = _old_primary;
    player.bwep = _old_secondary;
    UberCont.opt_hm_igotgunz = _old_toggle;
    UberCont.cwep[_race] = _old_stored;
    save_set_value("cwep", _race, _old_stored);
    save_set_value("cswep", _race, _old_start);
    save_set_value("hm_cwep", _race, _old_stored_key);
    save_set_value("hm_cswep", _race, _old_start_key);
}

function scrHMGameplayIsBoss() {
    if(array_contains(["OasisBoss","FrogQueen","BanditBoss","ScrapBoss","Hunter","HyperCrystal",
        "Technomancer","Nothing","NothingInactive","BecomeNothing","Captain"],object_get_name(object_index))) return true;
    if(!instance_is(id,CustomEnemy)) return false;
    var _names=["scorpionboss","turtle1","turtle2","turtle3","turtle4","ratboss","BIG BIRD","gatorboss","titank","guardianboss","GunGod"];
    if(array_contains(_names,name)) return true;
    return scrHMScriptRef(on_step)==scrHMScriptRef(hm_bosses_throne_mod_gml_Throne2Step);
}

function scrHMGameplayBoss() {
    if(ticks mod 300==0) {
        var _names=[];
        with(enemy) array_push(_names,[object_get_name(object_index),self[$ "name"],hp]);
        show_debug_message("HARDMODE BOSS STATE "+string(ticks)+" "+json_stringify(_names));
    }
    if(ticks>=90&&ticks<=150) with(enemy) if(!scrHMGameplayIsBoss() && self[$ "name"]!="portalblocker") hp=0;
    if(ticks==300) {
        var _seen=0;
        with(enemy) if(scrHMGameplayIsBoss()) {
            _seen++;
            var _floor=instance_nearest(x+60,y+60,Floor);
            if(instance_exists(_floor)) {other.player.x=_floor.x+16;other.player.y=_floor.y+16;}
        }
        scrHMGameplayCheck(_seen>0,"boss is spawned in this arena");
    }
    if(ticks==650) with(enemy) if(scrHMGameplayIsBoss()) hp=min(hp,max_hp*.4);
    if(ticks==990) with(enemy) if(scrHMGameplayIsBoss()) {
        var _away=instance_furthest(x,y,Floor);
        if(instance_exists(_away)) {other.player.x=_away.x+16;other.player.y=_away.y+16;}
    }
    if(ticks>=1000 && ticks<=1060) with(enemy) if(scrHMGameplayIsBoss()) hp=0;
    // Keep this automated observer out of the final portal's intentional
    // shrink/input-lock state while asserting cinematic control restoration.
    if(ticks>990 && instance_exists(Portal)) with(Portal) {
        if(point_distance(x,y,other.player.x,other.player.y)<80) {
            var _safe=instance_furthest(x,y,Floor);
            if(instance_exists(_safe)) {other.player.x=_safe.x+16;other.player.y=_safe.y+16;}
        }
    }
    if(ticks==1450) {
        var _alive=0;
        with(enemy) if(scrHMGameplayIsBoss() && hp>0) _alive++;
        scrHMGameplayCheck(_alive==0,"boss death finishes");
        scrHMGameplayCheck(player.can_walk,"cinematic releases walking");
        scrHMGameplayCheck(player.can_pick,"cinematic releases pickup");
    }
}

function scrHMGameplaySpecialBoss() {
    if(ticks==30) {
        if(mode=="throne2") {
            with(enemy) instance_destroy(id,false);
            with(player) scrHMModCall("mod","throne","throne_create",x,y-120);
        } else {
            var _statue=noone;
            with(CustomObject) if(name=="guardianstatue") { _statue=id;break; }
            scrHMGameplayCheck(instance_exists(_statue),"guardian statue generated from source");
            player.x=_statue.x;player.y=_statue.y+40;
        }
    }
    if(mode=="guardian" && ticks<350) with(CustomObject) if(name=="guardianstatue") {
        other.player.x=x;other.player.y=y+40;
    }
    if(ticks==31 || ticks==90 || ticks==210 || ticks==450) {
        var _state=[];
        with(CustomObject) array_push(_state,[name,self[$ "rot"],x,y]);
        with(CustomEnemy) array_push(_state,[name,hp,max_hp,on_step]);
        show_debug_message("HARDMODE SPECIAL STATE "+string(ticks)+" "+json_stringify(_state));
    }
    if(ticks==450) {
        var _seen=0;
        with(enemy) if(scrHMGameplayIsBoss()) _seen++;
        with(CustomObject) if(name=="guardianstatue") show_debug_message("HARDMODE STATUE "+json_stringify({rot:rot,x:x,y:y,player_x:other.player.x,player_y:other.player.y}));
        with(CustomEnemy) show_debug_message("HARDMODE SPECIAL ENEMY "+json_stringify({name:name,hp:hp}));
        scrHMGameplayCheck(_seen>0,"special boss becomes active");
    }
    if(ticks==800) with(enemy) if(scrHMGameplayIsBoss()) scr_hit(id,max_hp*.6,HitId.Player);
    if(ticks==1250) with(enemy) if(scrHMGameplayIsBoss()) scr_hit(id,max_hp*3,HitId.Player);
    if(ticks==2000) {
        var _alive=0;
        with(enemy) if(scrHMGameplayIsBoss() && hp>0) _alive++;
        scrHMGameplayCheck(_alive==0,"special boss death completes");
    }
}

function scrHMGameplayTitank() {
    if(ticks>900 && instance_exists(Portal)) {
        var _safe=instance_furthest(Portal.x,Portal.y,Floor);
        if(instance_exists(_safe)) {player.x=_safe.x+16;player.y=_safe.y+16;}
    }
    if(ticks mod 300==0) {
        var _state=[];
        with(enemy) array_push(_state,[object_get_name(object_index),self[$ "name"],hp,self[$ "can_die"]]);
        show_debug_message("HARDMODE TITANK STATE "+string(ticks)+" "+json_stringify(_state)+" portal="+string(instance_exists(Portal)));
    }
    if(ticks==90) with(enemy) hp=0; // Activate the original kill-threshold spawner.
    if(ticks==450) {
        var _tank=noone,_feet=0;
        with(CustomEnemy) {
            if(name=="titank") _tank=id;
            else if(!can_die) _feet++;
        }
        scrHMGameplayCheck(instance_exists(_tank),"Titank naturally spawned after city kills");
        scrHMGameplayCheck(!HMWorld.hm_titank_entering,"live tank releases the entrance blocker");
        scrHMGameplayCheck(_feet==_tank.legs,"all Titank leg damage receivers exist");
        scrHMGameplayCheck(!instance_exists(Portal),"no exit before Titank is defeated");
        player.x=_tank.x+80;player.y=_tank.y+100;
    }
    if(ticks==900) with(CustomEnemy) if(name!="titank"&&!can_die) scr_hit(id,1000,HitId.Player);
    if(ticks==2000) {
        var _tanks=0;
        with(CustomEnemy) if(name=="titank") _tanks++;
        scrHMGameplayCheck(_tanks==0,"destroying the legs completes Titank death sequence");
        scrHMGameplayCheck(player.can_walk&&player.can_pick,"Titank outro restores controls");
        scrHMGameplayCheck(instance_exists(Portal)||(self[$ "titank_exit_reached"]??false),"Titank and foot death produce a usable exit or complete its transition");
    }
}

function scrHMGameplayThrone() {
    if(ticks==30) {
        scrHMGameplayCheck(instance_exists(NothingInactive),"first throne stage generated");
        player.x=NothingInactive.x;player.y=NothingInactive.y+16;
    }
    if(ticks==80) with(NothingInactive) {
        show_debug_message("HARDMODE THRONE TRIGGER "+json_stringify({active:active,hp:hp,x:x,y:y,player_x:Player.x,player_y:Player.y,distance:distance_to_object(Player)}));
        hp=0;
    }
    if(ticks==600) {
        show_debug_message("HARDMODE THRONE PHASE "+json_stringify({inactive:instance_number(NothingInactive),becoming:instance_number(BecomeNothing),active:instance_number(Nothing)}));
        scrHMGameplayCheck(instance_exists(Nothing),"approach activates the first throne battle");
        with(BigGenerator) hp=0;
    }
    if(ticks==900) with(Nothing) scr_hit(id,100000,HitId.Player);
    if(ticks==1300) {
        var _seen=0;
        with(CustomEnemy) if(scrHMScriptRef(on_step)==scrHMScriptRef(hm_bosses_throne_mod_gml_Throne2Step)) _seen++;
        scrHMGameplayCheck(_seen==1,"first throne death starts exactly one Hardmode second stage");
    }
    if(ticks==1700) with(CustomEnemy) if(scrHMScriptRef(on_step)==scrHMScriptRef(hm_bosses_throne_mod_gml_Throne2Step)) scr_hit(id,100000,HitId.Player);
    if(ticks==2300) {
        var _seen=0;
        with(CustomEnemy) if(scrHMScriptRef(on_step)==scrHMScriptRef(hm_bosses_throne_mod_gml_Throne2Step)) _seen++;
        scrHMGameplayCheck(_seen==0,"second throne stage completes");
        scrHMGameplayCheck(array_length(global.hm_tasks)<200,"throne phase transition has bounded continuations");
    }
}

function scrHMGameplayHQ() {
    if(ticks==30) {
        hq_pickups=[];hq_expected=[];
        var _floor=instance_furthest(player.x,player.y,Floor);
        var _names=["secretweaponi1","secretweaponi2","secretweaponi3"];
        for(var _i=0;_i<array_length(_names);++_i) {
            var _pickup=instance_create(_floor.x+12+_i*2,_floor.y+16,WepPickup);
            _pickup.wep=global.hm_weapon_ids[$ _names[_i]];_pickup.ammo=100;
            array_push(hq_pickups,_pickup);array_push(hq_expected,_pickup.wep);
        }
    }
    if(ticks==90) for(var _i=0;_i<array_length(hq_pickups);++_i) {
        scrHMGameplayCheck(instance_exists(hq_pickups[_i]),"HQ pickup remains available");
        scrHMGameplayCheck(hq_pickups[_i].wep==hq_expected[_i],"HQ permits each of the three supplied IDPD weapons");
    }
}

function scrHMGameplayUI() {
    if(ticks==30) {
        var _menu=instance_create(0,0,MenuOptions);
        scrOptionsMenuChangeCategory(OptionCategory.Hardmode,false);
        scrHMGameplayCheck(_menu.item_count==8,"all single-player MOD settings visible in actual menu");
        for(var _i=0;_i<7;++_i) {
            var _opt=_menu.items[_i],_old=scrHMModGet("mod","options",_opt.hm_setting);
            method_execute(_opt.click,_opt);
            scrHMGameplayCheck(scrHMModGet("mod","options",_opt.hm_setting)!=_old,"menu click toggles setting");
            method_execute(_opt.click,_opt);
        }
    }
    if(ticks==90) {
        with(MenuOptions) instance_destroy();
        scrHMGameplayCheck(instance_exists(player),"closing settings retains player");
    }
}

function scrHMGameplayCheck(_condition,_message) {
    if(!_condition) throw "Gameplay assertion: "+_message;
    HMGameplayTest.checks++;
}

// Let actual multi-frame collision dispatch run while one enemy overlaps the
// player. The old FiredMaggot event emitted a new enemy on every contact frame.
function scrHMGameplayMaggot() {
    if(ticks==1) {
        with(enemy) instance_destroy(id,false);
        maggot_hits=0;
    }
    if(ticks>=10 && ticks<=110 && ticks mod 20==10) {
        with(enemy) instance_destroy(id,false);
        var _jump=instance_create(player.x,player.y,FiredMaggot);
        _jump.jumper=true;_jump.creator=player;_jump.speed=0;
        _jump.team=1;_jump.hp=1;
        jump_id=_jump;maggot_hits++;
    }
    if(ticks>=12 && ticks<=112 && ticks mod 20==12) {
        scrHMGameplayCheck(!instance_exists(jump_id),"jumping maggot ends after native player contact");
        scrHMGameplayCheck(instance_number(Maggot)+instance_number(FiredMaggot)==1,"one jumping maggot becomes exactly one normal maggot");
    }
    if(ticks==130) {
        with(enemy) instance_destroy(id,false);
        var _jump=instance_create(player.x+100,player.y,FiredMaggot);
        _jump.jumper=true;_jump.creator=player;_jump.speed=0;
        var _wall=instance_create(_jump.x,_jump.y,Wall);
        jump_id=_jump;test_wall=_wall;
    }
    if(ticks==132) {
        scrHMGameplayCheck(!instance_exists(jump_id),"jumping maggot lands at wall");
        scrHMGameplayCheck(instance_number(Maggot)+instance_number(FiredMaggot)==1,"wall landing creates one maggot");
        instance_destroy(test_wall,false);
    }
    if(ticks==150) scrHMGameplayCheck(maggot_hits==6,"six separate contact landings exercised");
}

function scrHMGameplayWeapons() {
    if(ticks<30) return;
    var _names=["secretweapon1","secretweapon2","secretweapon3","secretweaponi1","secretweaponi2",
        "secretweaponi3","secretweapong1","secretweapong2","secretweapong3","secretweapong4","secretweapong5"];
    var _index=floor((ticks-30)/90);
    if(_index>=array_length(_names)) return;
    var _weapon=global.hm_weapon_ids[$ _names[_index]],_phase=(ticks-30) mod 90;
    if(_phase==0 || _phase==45) {
        weapon_index=_index;
        // Exercise primary fire, asynchronous bursts, recoil and the carried
        // secondary hook in the actual player/AI/draw loop.
        with(player) {
            wep=_weapon;bwep=global.hm_weapon_ids[$ _names[(_index+1) mod 11]];
            reload=0;breload=0;infammo=true;gunangle=(_phase==0)?0:180;
            scrFire(wep,false);
        }
        scrHMGameplayCheck(player.reload==scr_weapon_get_load(_weapon),"reload "+_names[_index]);
        shots++;
    }
    if(_phase==89) {
        scrHMGameplayCheck(instance_exists(player),"carrier survives "+_names[_index]);
        scrHMGameplayCheck(array_length(global.hm_tasks)<300,"bounded tasks "+_names[_index]);
        show_debug_message("HARDMODE WEAPON FIRED "+_names[_index]);
    }
}

function scrHMGameplaySave() {
    if(ticks!=30) return;
    var _fields=["intropan","bossoutros","rads","weaponnames","coopchests","portals","rogue","flames","ratrevive","bossbars","throneballs","playerboost"];
    for(var _i=0;_i<array_length(_fields);++_i) {
        var _old=scrHMModGet("mod","options",_fields[_i]);
        scrHMModCall("mod","options","chat_command",_fields[_i]);
        scrHMGameplayCheck(scrHMModGet("mod","options",_fields[_i])!=_old,"option toggles "+_fields[_i]);
        scrHMModCall("mod","options","chat_command",_fields[_i]);
        scrHMGameplayCheck(scrHMModGet("mod","options",_fields[_i])==_old,"option restored "+_fields[_i]);
    }
    var _settings=string_split(scrHMStringLoad("hardsave.txt"),"*");
    scrHMGameplayCheck(array_length(_settings)==13,"settings file has all fields");
    global.hm_module_vars[$ "mod:maincode"].gce=17;
    global.hm_module_vars[$ "mod:bosses/turtles"].seenturtles=true;
    player.wep=global.hm_weapon_ids[$ "secretweapon2"];
    player.bwep=global.hm_weapon_ids[$ "secretweapong4"];
    var _wep=player.wep,_bwep=player.bwep,_area=GameCont.area,_subarea=GameCont.subarea;
    // Use the real disk save format and player recreation, not a direct
    // capture/restore pair, to catch serialization and native method issues.
    scrSavegameSave();
    scrHMGameplayCheck(file_exists(savegame_file),"save written to isolated profile");
    global.hm_module_vars[$ "mod:maincode"].gce=0;
    global.hm_module_vars[$ "mod:bosses/turtles"].seenturtles=false;
    with(Player) instance_destroy();
    scrHMGameplayCheck(scrSavegameLoad(),"disk continue succeeds");
    player=instance_find(Player,0);
    scrHMGameplayCheck(instance_number(Player)==1,"continue restores exactly one player");
    scrHMGameplayCheck(player.wep==_wep&&player.bwep==_bwep,"both custom weapons retained");
    scrHMGameplayCheck(GameCont.area==_area&&GameCont.subarea==_subarea,"custom area retained");
    scrHMGameplayCheck(global.hm_module_vars[$ "mod:maincode"].gce==17,"module progress retained");
    scrHMGameplayCheck(global.hm_module_vars[$ "mod:bosses/turtles"].seenturtles,"boss encounter retained");
    scrHMGameplayCheck(is_method(player.pref),"native player methods retained");
    with(player) {gunangle=0;infammo=true;scrFire(wep,false);}
    if(mode=="continue") {
        saved_area=_area;saved_subarea=_subarea;saved_wep=_wep;saved_bwep=_bwep;
        GameCont.can_advance_stage=false;
        room_goto(romGame);
    }
}


function scrHMGameplayRepairs102() {
    var _bandit=(mode=="bandit" || mode=="banditmelee");
    if(_bandit) {
        with(Portal) instance_destroy(id,false);
        GameCont.can_advance_stage=false;
    }
    if(mode=="portal" && ticks==5) {
        with(enemy) instance_destroy(id,false);
        with(Portal) instance_destroy(id,false);
        portal_test=instance_create(player.x+110,player.y,Portal);
        portal_test.endgame=100;
        scrHMModSet("mod","options","portals","1");
    }
    if(mode=="portal" && ticks==20) {player.x=portal_test.x;player.y=portal_test.y;player.speed=0;}
    if(mode=="portal" && ticks==35) instance_destroy(portal_test,false);
    if(mode=="portal" && ticks==38) {
        var _overlays=0;
        with(HMBinding) if(hm_code==scrHMScriptRef(hm_maincode_mod_gml_StablePortal)||hm_code==scrHMScriptRef(hm_maincode_mod_gml_PortalShrink)) _overlays++;
        scrHMGameplayCheck(_overlays==0,"portal renderers removed after portal closes");
    }
    if(_bandit && ticks==5) {
        global.__debug_health=true;
        with(enemy) instance_destroy(id,false);
        with(hitme) if(!instance_is(id,Player)) instance_destroy(id,false);
        with(Wall) if(point_distance(x,y,other.player.x,other.player.y)<192) instance_destroy(id,false);
        with(projectile) instance_destroy(id,false);
        with(CustomObject) instance_destroy(id,false);
        bandit_index=0;bandit_test=noone;
    }
    if(_bandit && ticks>=10 && ticks<=130 && ticks mod 30==10) {
        global.hm_tasks=[];
        with(enemy) instance_destroy(id,false);
        with(projectile) instance_destroy(id,false);
        with(CorpseActive) instance_destroy(id,false);
        with(Debris) instance_destroy(id,false);
        var _index=floor((ticks-10)/30);
        if(_index==0) bandit_test=hm_enemies_mod_gml_elitebandit_create(player.x+100,player.y,4);
        if(_index==1) bandit_test=hm_enemies_mod_gml_elitebanditsleep_create(player.x+100,player.y);
        if(_index==2) bandit_test=instance_create(player.x+100,player.y,Bandit);
        if(_index==3) bandit_test=hm_enemies_mod_gml_elitebandit_create(player.x+100,player.y,4);
        if(_index==4) bandit_test=hm_enemies_mod_gml_elitebanditsleep_create(player.x+100,player.y);
        bandit_test.friction=10;bandit_test.speed=0;
        bandit_test.alrm1=10000;
        // First three paths use actual lethal bullet collision, remaining
        // ones use a nonlethal hit before the lethal hit and death tick.
        var _bullet=instance_create(bandit_test.x,bandit_test.y,(mode=="banditmelee")?Slash:Bullet1);
        _bullet.team=team_player;_bullet.creator=player;_bullet.speed=0;
        _bullet.damage=(_index>=3)?1:50;
        _bullet.hitid=HitId.Player;
        bandit_index=_index;
    }
    if(_bandit && ticks>=16 && ticks<=136 && ticks mod 30==16 && bandit_index>=3) {
        scrHMGameplayCheck(instance_number(enemy)==1,"nonlethal hit leaves exactly one bandit");
        if(bandit_index==4) {
            var _awake=instance_find(CustomEnemy,0);
            show_debug_message("HARDMODE BANDIT WAKE "+json_stringify({hp:_awake.hp,max_hp:_awake.max_hp,hurtfor:_awake.hurtfor,tick:ticks}));
            scrHMGameplayCheck(_awake.on_step==scrHMScriptRef(hm_enemies_mod_gml_elitebandit_step),"damaged sleeper wakes into armed bandit");
            scrHMGameplayCheck(_awake.hp==3,"waking retains exact nonlethal damage");
        }
        with(enemy) {
            var _bullet=instance_create(x,y,(other.mode=="banditmelee")?Slash:Bullet1);
            _bullet.team=team_player;_bullet.creator=other.player;_bullet.speed=0;_bullet.damage=50;_bullet.hitid=HitId.Player;
        }
    }
    if(_bandit && ticks>=28 && ticks<=148 && ticks mod 30==28) {
        with(enemy) show_debug_message("HARDMODE BANDIT RESIDUAL "+json_stringify({obj:object_get_name(object_index),name:self[$ "name"],hp:hp,can_die:self[$ "can_die"],step:self[$ "on_step"],x:x,y:y,tick:other.ticks}));
        scrHMGameplayCheck(!instance_exists(bandit_test),"bandit variant dies to real projectile "+string(bandit_index));
        scrHMGameplayCheck(instance_number(enemy)==0,"dead bandit leaves no replacement enemy "+string(bandit_index));
    }

    if(mode=="fog" && ticks==10) {screen_save(game_directory+"fog.png");show_debug_message("HARDMODE FOG STATE "+json_stringify({fog:TopCont.fog,scroll:TopCont.fogscroll}));}
    if(mode=="visual" && ticks==5) {
        with(enemy) instance_destroy(id,false);
        hm_bosses_bossintros_mod_gml_boss_trigger("BIG BANDIT",sprBossIntroBackLayer,sprBossIntro,mskNone,player,0);
    }
    if(mode=="visual" && array_contains([6,10,15,20,25,35,45,55],ticks)) screen_save(game_directory+"intro-"+string(ticks)+".png");

    if(mode=="stale" && ticks==10) {
        with(enemy) instance_destroy(id,false);
        var _ghost=instance_create(player.x+30,player.y,CustomObject);
        instance_destroy(_ghost,false);
        var _boss=instance_create(player.x+70,player.y,BanditBoss);
        _boss.target=_ghost;_boss.ammo=5;_boss.newintro=-1;
        with(HMWorld) hm_enemies_mod_gml_step();
        scrHMGameplayCheck(instance_exists(_boss),"dead target does not remove bandit boss");
        instance_destroy(_boss,false);
        var _boss=instance_create(player.x+70,player.y,OasisBoss);
        _boss.target=_ghost;_boss.newintro=1;
        with(HMWorld) hm_enemies_mod_gml_step();
        scrHMGameplayCheck(instance_exists(_boss),"stale oasis intro target is safe");
        instance_destroy(_boss,false);
    }
    if(mode=="frog" && ticks==10) {
        with(Portal) instance_destroy(id,false);
        with(WepPickup) instance_destroy(id,false);
        var _skull=instance_create(player.x+30,player.y,CustomEnemy);
        _skull.spr_dead=sprMaggotDead;
        with(_skull) hm_props_mod_gml_fishskull_dead();
        instance_destroy(_skull,false);
        frog_pickup=instance_find(WepPickup,0);
        scrHMGameplayCheck(instance_exists(frog_pickup),"fish skull produces pickup");
        scrHMGameplayCheck(frog_pickup.wep==wep_frog_pistol,"fish skull produces Frog Pistol ID");
    }
    if(mode=="frog" && ticks==12) {
        scrHMGameplayCheck(frog_pickup.sprite_index==sprFrogBlaster,"Frog Pistol pickup uses its own sprite");
        scrHMGameplayCheck(frog_pickup.name==scr_weapon_get_name(frog_pickup.wep),"pickup label matches assigned weapon");
    }
    if(mode=="scorpion" && ticks==10) {
        with(enemy) instance_destroy(id,false);
        scorpion_test=hm_bosses_scorpionboss_mod_gml_scorpionboss_create(player.x+120,player.y);
        scorpion_test.intro=1;scorpion_test.target=player;
        scorpion_test.hp=scorpion_test.max_hp/2;
        scorpion_test.nexthurt=current_frame+2;
        with(scorpion_test) hm_bosses_scorpionboss_mod_gml_scorpionboss_step();
        scrHMGameplayCheck(array_length(global.hm_tasks)>0,"injured scorpion schedules retaliation");
    }
    if(mode=="scorpion" && ticks==28) {
        scrHMGameplayCheck(instance_exists(scorpion_test),"scorpion delayed retaliation completes");
        scrHMGameplayCheck(instance_number(Dust)+instance_number(DustOLD)>0,"scorpion retaliation produces original particles");
        instance_destroy(scorpion_test,false);
    }
    if(mode=="crowd" && array_contains([10,20,30],ticks)) {
        with(enemy) instance_destroy(id,false);
        var _count=(ticks==10)?32:((ticks==20)?128:256);
        for(var _i=0;_i<_count;++_i) {
            var _e=instance_create(player.x+100+(_i mod 16)*10,player.y+floor(_i/16)*10,(_i mod 2)?Bandit:Scorpion);
            _e.target=player;
        }
        var _samples=[];
        random_set_seed(102);
        repeat(25) {
            var _t=get_timer();
            with(HMWorld) hm_enemies_mod_gml_step();
            array_push(_samples,get_timer()-_t);
        }
        show_debug_message("HARDMODE CROWD PROFILE "+json_stringify({enemies:_count,rate:rate,samples_us:_samples}));
        scrHMGameplayCheck(instance_number(enemy)==_count,"crowd benchmark preserves population");
    }
}


function scrHMGameplayRender102() {
    if(mode!="portal" || ticks<7 || ticks>32) return;
    var _stable=0,_shrink=0;
    with(HMBinding) {
        if(hm_code==scrHMScriptRef(hm_maincode_mod_gml_StablePortal)) _stable++;
        if(hm_code==scrHMScriptRef(hm_maincode_mod_gml_PortalShrink)) _shrink++;
    }
    scrHMGameplayCheck(_stable==1,"one portal renderer on every physical frame");
    if(ticks>=22) scrHMGameplayCheck(_shrink==1,"shrink renderer survives extra render frame");
    if(ticks>=23 && ticks<=30) {
        var _before=player.angle;
        with(HMBinding) if(hm_code==scrHMScriptRef(hm_maincode_mod_gml_PortalShrink)) scrHMBindingDraw();
        scrHMGameplayCheck(player.angle-_before==(HMWorld.logic_tick?5:0),"shrink rotation changes only on logic tick");
    }
}

function scrHMGameplayIsolate103() {
    global.hm_tasks=[];
    with(enemy) instance_destroy(id,false);
    with(becomenemy) instance_destroy(id,false);
    with(CustomObject) instance_destroy(id,false);
    with(projectile) instance_destroy(id,false);
    with(Portal) instance_destroy(id,false);
    with(Corpse) instance_destroy(id,false);
    with(HMBinding) instance_destroy(id,false);
    HMWorld.hm_titank_entering=false;
}

function scrHMGameplayRepairs103() {
    if(mode=="caves103" && ticks<=30) show_debug_message("HARDMODE CAVES TICK "+string(ticks)+" tasks="+string(array_length(global.hm_tasks)));
    if(mode=="contracts103" && ticks==10) {
        scrHMGameplayIsolate103();
        HMWorld.hm_titank_entering=true;
        with(HMWorld) event_perform(ev_other,ev_room_end);
        scrHMGameplayCheck(!scrHMPendingBoss(),"interrupted boss entrance cannot block the next room or run");
        var _saved=[GameCont.area,GameCont.subarea];
        with(GameCont) {area=3;subarea=3;lastarea=3;lastsubarea=2;scrHMAreaTransit();}
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("ravenboss")&&GameCont.subarea==3,"3-2 proceeds to Raven 3-3 without caves alias collision");
        with(GameCont) scrHMAreaAdvance();
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("junkyard")&&GameCont.subarea==4,"Raven exits into extended junkyard 3-4");
        with(GameCont) scrHMAreaAdvance();
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("junkyard")&&GameCont.subarea==5,"extended junkyard retains 3-5");
        with(GameCont) scrHMAreaAdvance();
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("caves")&&GameCont.subarea==1,"3-5 proceeds to caves 4-1");
        GameCont.area=_saved[0];GameCont.subarea=_saved[1];
        var _dest=scrHMConsoleDestination(5,3);
        scrHMGameplayCheck(_dest[0]==scrHMAreaResolve("city")&&_dest[1]==3,"console 5-3 resolves to Titank arena");
        _dest=scrHMConsoleDestination(2,2);
        scrHMGameplayCheck(_dest[0]==scrHMAreaResolve("sewers")&&_dest[1]==2,"console 2-2 resolves to Hardmode sewers");
        _dest=scrHMConsoleDestination(3,3);
        scrHMGameplayCheck(_dest[0]==scrHMAreaResolve("ravenboss"),"console 3-3 resolves to Raven");
        UberCont.opt_console=false;UberCont.opt_orig_console=false;
        scrHMGameplayCheck(!UberCont.opt_console,"console preference can be off independently of run build");
        var _flame=instance_create(player.x+40,player.y,Flame);
        with(_flame) {_flame=hm_enemies_mod_gml_Flame_create(x,y);}
        scrHMGameplayCheck(instance_exists(_flame)&&_flame.name=="Flame"&&_flame.deflected==false,"native Flame conversion initializes all inherited fields");
        scrHMGameplayCheck(is_real(_flame.knockback_speed)&&is_real(_flame.team),"converted Flame retains recoil and team");
        var _oldmusic=MusCont.music_sound,_song=MusCont.song;
        scrHMSoundMusic(_song);
        scrHMGameplayCheck(MusCont.music_sound==_oldmusic,"same area theme keeps playback handle");
        with(MusCont) event_perform(ev_alarm,11);
        if(scrHMAreaHas(GameCont.area)) scrHMGameplayCheck(MusCont.song==_song,"native area alarm cannot replace custom theme with silence");
        scrHMGameplayCheck(scrHMLocalize("REACH THE FROZEN CITY")=="抵达冰冻都市","unlock hints use Chinese catalog");
    }
    if(mode=="sewer103" && ticks==40) {
        scrHMGameplayCheck(instance_exists(PizzaEntrance),"2-2 delayed area_start produces pizza manhole");
        scrHMGameplayCheck(MusCont.song==custom_sound_check(mus2),"sewer theme survives room-start alarm");
        var _old=MusCont.music_sound;
        with(GameCont) scrHMAreaCall(GameCont.area,"area_setup");
        scrHMGameplayCheck(MusCont.music_sound==_old,"next stage with same song does not restart music");
        var _floor=instance_furthest(player.x,player.y,Floor);
        bank_x=_floor.x;bank_y=_floor.y;
        bank_wall=collision_point(bank_x+56,bank_y+8,Wall,false,false);
        if(!instance_exists(bank_wall)) bank_wall=instance_create(bank_x+48,bank_y,Wall);
        with(instance_create(bank_x+48,bank_y,PortalClear)) {hm_water_clear=true;scrHMSewerBank(other.bank_wall);}
        var _plain=0;
        with(Floor) if(x==other.bank_x+48&&y==other.bank_y&&sprite_index==sprFloor2) _plain++;
        scrHMGameplayCheck(_plain>0,"water bank clearance creates an intact floor");
    }
    if(mode=="sewer103" && ticks==20) {
        var _water=noone,_near=infinity;
        with(Floor) if(traction==2 && point_distance(x+16,y+16,other.player.x,other.player.y)<_near) {
            _water=id;_near=point_distance(x+16,y+16,other.player.x,other.player.y);
        }
        scrHMGameplayCheck(instance_exists(_water),"sewer generates swimmable water");
        player.x=_water.x+16;player.y=_water.y+16;
    }
    if(mode=="sewer103" && ticks==30) scrHMGameplayCheck((player[$ "swimming"]??false)&&player.image_alpha==0,"real water entry uses the cropped swimming renderer");
    if(mode=="horror103" && ticks==10) {
        scrHMGameplayIsolate103();
        guardian=instance_create(player.x+100,player.y,DogGuardian);
    }
    if(mode=="horror103" && ticks==12) {
        // Let b24 set its real guardian drop before combat. An instant kill
        // in the creation callback bypassed that source hook at 60 FPS;
        // restored walking children could absorb the larger native drop
        // and legitimately split, invalidating the old exact-count check.
        scrHMGameplayCheck(guardian.norads==1,"normal MOD guardian radiation setup runs before the combat death");
        scr_hit(guardian,10000,HitId.Player);
    }
    if(mode=="horror103" && ticks==60) {
        var _count=0;
        with(HostileHorror) {
            _count++;
            scrHMGameplayCheck(hp<=16&&max_hp==16,"guardian child has sixteen effective HP");
            scrHMGameplayCheck(spr_idle==sprEnemyHorrorIdle&&sprite_index!=sprMutant11Idle,"guardian child uses hostile Horror art");
            scrHMGameplayCheck(ammo==0&&charge==100,"guardian child cannot fire radiation beam");
        }
        show_debug_message("HARDMODE HORROR103 CHILDREN "+string(_count));
        scrHMGameplayCheck(_count==3,"dog guardian corpse generates three Horrors after normal source initialization");
        scrHMGameplayCheck(!instance_exists(HorrorBullet),"guardian child creates no radiation projectiles");
        with(HostileHorror) scr_hit(id,16,HitId.Player);
    }
    if(mode=="horror103" && ticks==70) scrHMGameplayCheck(!instance_exists(HostileHorror),"sixteen damage kills all guardian children");
    if(mode=="caves103" && ticks==10) {
        scrHMGameplayCheck(instance_exists(HyperCrystal),"cursed caves contain HyperCrystal");
        with(InvSpider) hp=max_hp;
        with(HyperCrystal) {nospin=0;direction=0;hm_test_x=x;}
        cursed_ammo=instance_create(player.x+100,player.y+100,CursedPickup);
    }
    if(mode=="caves103" && ticks==25) {
        var _moved=false;with(HyperCrystal) if(abs(x-hm_test_x)>.2) _moved=true;
        scrHMGameplayCheck(_moved,"HyperCrystal can move with identical idle/fire sprites");
        with(HyperCrystal) hp=0;
    }
    if(mode=="caves103" && ticks==220) {
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("caves"),"HyperCrystal death restores ordinary caves");
        scrHMGameplayCheck(!instance_exists(InvSpider)&&!instance_exists(InvLaserCrystal),"cursed spiders and crystals are converted");
        var _cursed=0;with(Floor) if(array_contains([sprFloor104,sprFloor104B,sprFloor104Explo],sprite_index)) _cursed++;
        scrHMGameplayCheck(_cursed==0,"restoration wave converts all cursed floors");
        if(instance_exists(cursed_ammo)) scrHMGameplayCheck(cursed_ammo.object_index==AmmoPickup&&!cursed_ammo.cursed,"restoration decurses modern ammunition subclass");
        scrHMGameplayCheck(array_length(global.hm_tasks)<100,"terrain conversion finishes without growing continuation queue");
    }
    if(mode=="fist103" && ticks==10) {
        scrHMGameplayIsolate103();
        fist=instance_create(player.x+30,player.y,CustomProjectile);
        with(fist) {name="testfist";sprite_index=sprFlakBullet;mask_index=mskFlakBullet;team=1;speed=8*timescale;direction=0;
            hm_fist_timer0=0;hm_fist_timer1=0;alarm[0]=-1;alarm[1]=-1;hitid=HitId.None;
            on_step=hm_bosses_gatorboss_mod_gml_Gatorfist;on_wall=hm_bosses_gatorboss_mod_gml_Gatorfist_wall;}
        fist_wall=instance_create(fist.x+24,fist.y,Wall);
    }
    if(mode=="fist103" && ticks==18) {
        scrHMGameplayCheck(instance_exists(fist),"gator fist survives passage through wall");
        scrHMGameplayCheck(!instance_exists(fist_wall),"gator fist clears obstructing wall");
        scrHMGameplayCheck(fist.hm_fist_timer1>=8,"fist age increments independently of native alarms");
    }
    if(mode=="fist103" && ticks==26) scrHMGameplayCheck(instance_exists(SmallExplosion),"gator fist produces delayed explosions along path");
    if(mode=="laser103" && ticks==10) {
        scrHMGameplayIsolate103();
        laser_tank=hm_enemies_mod_gml_IDPDTank_create(player.x+70,player.y,0);
        with(laser_tank) {spawnanimation=0;spr_idle=global.hm_module_vars[$ "mod:enemies"].IDPDTankidle;alrm1=1;gunangle=180;speed=0;}
        laser_seen=false;
    }
    if(mode=="laser103" && ticks>10) {
        with(Laser) if(self[$ "hm_idpd_beam"]??false) {
            other.laser_seen=true;
            scrHMGameplayCheck(alarm[0]<0,"IDPD beam does not retrace from endpoint");
            scrHMGameplayCheck(abs(angle_difference(image_angle,point_direction(xstart,ystart,x,y)))<1,"IDPD beam points from muzzle toward impact");
            scrHMGameplayCheck(image_xscale>0,"IDPD beam uses native positive length");
        }
    }
    if(mode=="laser103" && ticks==250) scrHMGameplayCheck(laser_seen,"IDPD tank actually fires its charged beam");
    if(mode=="skull103" && ticks==20) {
        var _found=0;with(CustomHitme) if(name=="fishskull") {
            _found++;
            scrHMGameplayCheck(hp==(GameCont.loops>0?3000:100)&&max_hp==hp,"oasis fish skull has requested loop-dependent HP");
        }
        scrHMGameplayCheck(_found==1,"full-health 1-2 generation contains one fish skull");
    }
    if(mode=="bounds103" && ticks==10) {
        scrHMGameplayIsolate103();
        rescued=hm_enemies_mod_gml_elitebandit_create(9500,9500,0);
        wall_actor=instance_create(9500,9500,Wall);wall_static=instance_create(9500,9500,LaserCrystal);
        initial_static=[wall_static.x,wall_static.y];
    }
    if(mode=="bounds103" && ticks==60) {
        scrHMGameplayCheck(instance_exists(rescued)&&rescued.hp>0,"off-map walking bandit is rescued alive");
        with(rescued) scrHMGameplayCheck(place_meeting(x,y,Floor)&&!place_meeting(x,y,Wall),"rescued bandit stands on usable floor");
        scrHMGameplayCheck(instance_exists(wall_static)&&wall_static.x==initial_static[0]&&wall_static.y==initial_static[1],"wall crystal remains an authored wall enemy");
    }
    if(mode=="scorpion103" && ticks==10) {
        scrHMGameplayIsolate103();
        // This fixture measures the death sequence's own 30 Hz timeline.
        // Cinematic pause/resume is exercised separately by scorpion105.
        scrHMModSet("mod","options","bossoutros","0");
        loop_scorpion=hm_bosses_scorpionboss_mod_gml_scorpionboss_create(player.x+100,player.y);
        loop_scorpion.intro=1;
        scorpion_initial103=false;scorpion_final103=false;
    }
    if(mode=="scorpion103" && ticks==30) scr_hit(loop_scorpion,100000,HitId.Player);
    if(mode=="scorpion103" && ticks>30) {
        var _initial=0,_final=0;
        with(EnemyBullet2) {
            if(self[$ "fakeEnemyBullet"]??false) _initial++;
            if(self[$ "fancy"]??false) _final++;
        }
        if(_initial>200) scorpion_initial103=true;
        if(_final>0 && !scorpion_final103) {
            scorpion_final103=true;
            show_debug_message("HARDMODE SCORPION103 WAVE "+json_stringify({tick:ticks,count:_final}));
        }
    }
    if(mode=="scorpion103" && ticks==62) {
        scrHMGameplayCheck(scorpion_initial103,"loop scorpion delayed death burst survives boss destruction");
    }
    if(mode=="scorpion103" && ticks==130) {
        scrHMGameplayCheck(scorpion_final103,"loop scorpion final accelerated death wave is emitted");
    }
    if(mode=="exit103" && ticks==20) {
        with(enemy) hp=0;
    }
    if(mode=="exit103" && ticks>=20 && instance_exists(Portal)) {
        var _safe=instance_furthest(Portal.x,Portal.y,Floor);
        if(instance_exists(_safe)) {player.x=_safe.x+16;player.y=_safe.y+16;}
    }
    if(mode=="exit103" && ticks==150) {
        var _corpses=[];with(Corpse) array_push(_corpses,[object_get_name(object_index),alarm[0],self[$ "hm_exit_corpse"]]);
        show_debug_message("HARDMODE CLEARANCE "+json_stringify({enemies:instance_number(enemy),becoming:instance_number(becomenemy),pending:scrHMPendingBoss(),corpses:_corpses}));
        scrHMGameplayCheck(!scr_check_enemies(),"ordinary fifth-area enemies are all cleared");
        scrHMGameplayCheck(instance_exists(Portal),"ordinary fifth-area clearance produces exit");
    }
    if(mode=="goto103" && ticks==10) {
        scrHMGameplayCheck(scrHMConsoleCommand("5-3",1),"console accepts Hardmode destination");
    }
    if(mode=="goto103" && ticks==100) {
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("city")&&GameCont.subarea==3&&GameCont.loops==1,"real console transition reaches exact extended destination");
        var _spawner=false;with(CustomObject) if(name=="wanttitank") _spawner=true;
        scrHMGameplayCheck(_spawner,"console destination retains real Hardmode boss spawner");
    }
    if(mode=="performance103" && ticks==10) {
        scrHMGameplayIsolate103();
        repeat(512) with(instance_create(9500+random(400),9500+random(400),EnemyBullet2)) {team=1;speed=0;friction=0;}
        var _old=[],_now=[];
        repeat(30) {
            var _start=get_timer(),_targets=scrHMInstances(scrHMMatching(projectile,"team",1));
            var _previous=get_timer()-_start;
            var _start=get_timer(),_direct=scrHMMatching(projectile,"team",1);
            array_push(_old,_previous);array_push(_now,get_timer()-_start);
            scrHMGameplayCheck(array_length(_targets)==512&&array_length(_direct)==512,"optimized projectile filter preserves full snapshot");
        }
        array_sort(_old,true);array_sort(_now,true);
        show_debug_message("HARDMODE FILTER PROFILE "+json_stringify({projectiles:512,before_us:_old[15],after_us:_now[15],samples:30}));
    }
    if(mode=="route103" && room_ticks==60) {
        var _expected=[[3,1],[3,2],[scrHMAreaResolve("ravenboss"),3],[scrHMAreaResolve("junkyard"),4],[scrHMAreaResolve("junkyard"),5],[scrHMAreaResolve("caves"),1]];
        var _index=route_rooms-1;
        scrHMGameplayCheck(_index<array_length(_expected),"targeted route has six stages");
        scrHMGameplayCheck(GameCont.area==_expected[_index][0]&&GameCont.subarea==_expected[_index][1],"real junkyard route visits each expected stage in order");
        if(_index<5) {GameCont.skillpoints=0;GameCont.ultrapoints=0;GameCont.crownpoints=0;GameCont.can_advance_stage=true;GameCont.is_level_ended=true;room_restart();}
    }
}

function scrHMGameplayRender103() {
    if(!surface_exists(application_surface)) return;
    if(mode=="assassin31" && ticks==30) {
        var _sheet=surface_create(14*24,24);
        surface_set_target(_sheet);
        draw_clear_alpha(c_black,0);
        for(var _i=0;_i<14;_i++) draw_sprite(sprMeleeFake,_i,_i*24+12,12);
        surface_reset_target();
        for(var _i=0;_i<14;_i++) {
            scrHMGameplayCheck(surface_getpixel(_sheet,_i*24+11,12)==make_color_rgb(70,60,44),
                "every rendered frame has the assassin scarf");
        }
        scrHMGameplayCheck(surface_getpixel(_sheet,17,19)==make_color_rgb(40,20,39)
            && surface_getpixel(_sheet,2*24+17,19)==make_color_rgb(252,56,0),
            "eye opens without changing disguise");
        surface_save(_sheet,game_directory+"assassin-frames.png");
        surface_free(_sheet);
        surface_save(application_surface,game_directory+"assassin-room.png");
    }
    if(mode=="sewer103" && ticks==60) surface_save(application_surface,game_directory+"swimming.png");
    if(mode=="laser103" && !(self[$ "laser_captured"]??false)) {
        var _beam=false;with(Laser) if(self[$ "hm_idpd_beam"]??false) _beam=true;
        if(_beam) {surface_save(application_surface,game_directory+"idpd-laser.png");laser_captured=true;}
    }
}

function scrHMGameplayRepairs104() {
    if(mode=="errors104" && ticks==10) {
        scrHMGameplayIsolate103();
        var _ring=instance_create(player.x+60,player.y,ReviveCircle);
        var _corpse=instance_create(_ring.x,_ring.y,Corpse);
        _corpse.specialrevive="rogue";_corpse.sprite_index=sprGruntDead;_corpse.mask_index=mskBandit;
        _ring.alarm[0]=4;
        with(HMWorld) hm_props_mod_gml_step();
        scrHMGameplayCheck(!instance_exists(_corpse),"revive field uses the native other.alarm[0] without an unset alarm0");
        var _boss=hm_bosses_gatorboss_mod_gml_gatorboss_create(player.x+90,player.y);
        _boss.target=player;_boss.targetvisible=1;_boss.alrm2=2;_boss.alrm0=20;
        instance_create(player.x+50,player.y,Gator);
        instance_destroy(player,false);
        gator104=_boss;
    }
    if(mode=="errors104" && ticks==40) {
        scrHMGameplayCheck(instance_exists(gator104),"gator AI survives player destruction for thirty ticks");
        scrHMGameplayCheck(!gator104.targetvisible,"gator cannot command friends against a dead player");
    }
    if(mode=="raven104" && ticks==10) {
        scrHMGameplayIsolate103();
        scrHMModSet("mod","options","intropan","0");UberCont.opt_bossintros=0;
        // Deep walls may be packed into larger collision blocks. A stable
        // floor lane opens their actual footprint instead of deleting by origin.
        for(var _i=0;_i<12;++_i) for(var _j=0;_j<6;++_j) instance_create(14000+32*_i,14000+32*_j,Floor);
        player.x=14048;player.y=14096;
        raven104=hm_bosses_ravenboss_mod_gml_ravenboss_create(14144,14096);
        with(raven104) {flying=false;z=0;sprite_index=spr_idle;alrm2=0;alrm3=0;alrm4=0;alrm1=1;alrm0=1000;ammo=3;target=other.player;targetvisible=1;}
    }
    if(mode=="raven104" && ticks==12) {
        // A legitimate random liftoff can refill ammo on the same tick as
        // firing. Observe real projectiles rather than infer firing from ammo.
        var _shots=0;with(JockRocket) if(creator==other.raven104) {_shots++;instance_destroy(id,false);}
        scrHMGameplayCheck(_shots>0,"Raven fires its real native rocket while standing");
        with(raven104) {x=14144;y=14096;speed=0;flying=false;z=0;sprite_index=spr_walk;alrm2=0;alrm3=0;alrm4=0;alrm0=1000;alrm1=1;ammo=3;}
    }
    if(mode=="raven104" && ticks==14) {
        var _shots=0;with(JockRocket) if(creator==other.raven104) _shots++;
        scrHMGameplayCheck(_shots>0,"Raven fires a new native rocket while walking too");
    }
    if(mode=="water104" && ticks==25) {
        water104=noone;dry104=noone;
        with(Floor) {
            if(traction==2 && !instance_exists(other.water104)) other.water104=id;
            if(traction!=2 && object_index==Floor && !instance_exists(other.dry104)) other.dry104=id;
        }
        scrHMGameplayCheck(instance_exists(water104)&&instance_exists(dry104),"sewer has actual water cells and dry bank cells");
        player.x=water104.x+16;player.y=water104.y+16;
        with(HMWorld) scrHMSewerTick();
        scrHMGameplayCheck(player.swimming&&player.image_alpha==0,"point in actual water enters swimming");
        player.x=dry104.x+16;player.y=dry104.y+16;
        var _decoration=instance_create(player.x,player.y,CustomObject);_decoration.sprite_index=mskPlayer;
        with(HMWorld) scrHMSewerTick();
        scrHMGameplayCheck(!player.swimming&&player.image_alpha==1,"overlapping unrelated custom props cannot keep a swimmer on land");
        scrHMGameplayCheck(!scrHMWaterAt(dry104.x+16,dry104.y+16),"dry bank has no swim state despite adjacent water");
        var _lid=noone;with(PizzaEntrance) {_lid=id;break;}
        scrHMGameplayCheck(instance_exists(_lid)&&_lid.depth<dry104.depth,"pizza manhole is above the final bank depth");
        var _samples=[];repeat(40) {
            var _start=get_timer();with(HMWorld) scrHMSewerTick();array_push(_samples,get_timer()-_start);
        }
        array_sort(_samples,true);show_debug_message("HARDMODE SEWER104 PROFILE "+json_stringify({median_us:_samples[20],entities:instance_number(hitme),floors:instance_number(Floor),walls:instance_number(Wall)}));
    }
    if(mode=="walls104" && ticks==10) {
        var _interior=0,_checked=0;with(Wall) if((self[$ "hm_interior_wall"]??false) && distance_to_point(10016,10016)<4096) {
            _interior++;
            if(_checked<100) {scrHMGameplayCheck(position_meeting(x+8,y+8,Wall),"interior wall cell retains native collision");_checked++;}
        }
        scrHMGameplayCheck(_interior>100,"interior is filled beyond the former two edge layers");
        var _old=GameCont.area;GameCont.area=scrHMAreaResolve("caves");
        scrHMWallThemeStart(player);
        wall_target104=scrHMAssetIndex("sprWall"+string(GameCont.area)+"Top");
        wall_trans104=scrHMAssetIndex("sprWall"+string(GameCont.area)+"Trans");
    }
    if(mode=="walls104" && ticks==245) {
        var _outer=0;
        with(Wall) if(distance_to_point(10016,10016)<4096) {
            if(topspr!=other.wall_target104) show_debug_message("HARDMODE WALL104 MISMATCH "+json_stringify({x:x,y:y,actual:topspr,target:other.wall_target104,area:GameCont.area,queue:array_length(HMWorld.hm_wall_theme_queue),index:HMWorld.hm_wall_theme_index}));
            scrHMGameplayCheck(topspr==other.wall_target104,"wall theme wave reaches outer and inner wall tops");
            if(self[$ "hm_interior_wall"]??false) _outer++;
        }
        with(TopSmall) if(distance_to_point(10016,10016)<4096) scrHMGameplayCheck(sprite_index==other.wall_trans104,"outer transition tiles follow the same color change");
        scrHMGameplayCheck(_outer>100,"color update preserves interior collisions");
    }
    if(mode=="walls104" && ticks==250) {
        var _samples=[];
        repeat(32) {
            var _wall=instance_nearest(player.x,player.y,Wall),_xx=_wall.x,_yy=_wall.y;
            var _start=get_timer();scrWallDestroy(_wall);array_push(_samples,get_timer()-_start);
            scrHMGameplayCheck(position_meeting(_xx+8,_yy+8,FloorExplo)&&!position_meeting(_xx+8,_yy+8,Wall),"native wall destruction opens each new collision cell");
        }
        array_sort(_samples,true);
        show_debug_message("HARDMODE WALLBREAK104 PROFILE "+json_stringify({median_us:_samples[16],maximum_us:_samples[31],walls:instance_number(Wall),samples:32}));
    }
    if(mode=="oasis104" && ticks==10) {
        scrHMGameplayCheck(!TopCont.darkness,"Oasis is a bright area independent of its numeric custom ID");
    }
    if(mode=="intro104" && ticks==10) {
        scrHMGameplayIsolate103();
        var _bullet=instance_create(player.x+20,player.y,EnemyBullet2);_bullet.speed=2*timescale;
        intro_bullet104=_bullet;intro_speed104=_bullet.speed;
        var _waterfloor=instance_nearest(player.x+32,player.y,Floor);_waterfloor.traction=2;
        HMWorld.hm_water_map=undefined;
        intro_gator104=instance_create(_waterfloor.x+16,_waterfloor.y+16,BuffGator);
        scrHMGameplayCheck(scrHMWaterAt(intro_gator104.x,intro_gator104.y),"intro fixture places the gator in real water");
        intro_target104=instance_create(player.x+180,player.y-60,CustomObject);
        intro_start104=point_distance(view_xview_center,view_yview_center,intro_target104.x,intro_target104.y);
        hm_bosses_bossintros_mod_gml_boss_trigger("BIG BIRD",mskNone,mskNone,mskNone,intro_target104,0);
        var _intro=noone;with(CustomObject) if(name=="bossintro") {_intro=id;break;}
        scrHMGameplayCheck(global.hm_camera_targets[player.index]==_intro,"intro explicitly owns the active camera target");
        scrHMGameplayCheck(player.hm_portrait_frozen&&_bullet.hm_portrait_frozen,"portrait freezes actors and projectiles once");
        with(HMWorld) scrHMSewerTick();
        scrHMGameplayCheck(intro_gator104.speed==0,"sewer global water tick cannot move a portrait-frozen gator");
        var _start=get_timer();with(_intro) scrHMBossStep104();
        show_debug_message("HARDMODE INTRO104 PROFILE "+json_stringify({step_us:get_timer()-_start,records:array_length(_intro.hm_portrait_records)}));
    }
    if(mode=="intro104" && ticks==18) {
        scrHMGameplayCheck(point_distance(view_xview_center,view_yview_center,intro_target104.x,intro_target104.y)<intro_start104*.7,"real BackCont camera moves toward the cinematic target");
    }
    if(mode=="intro104" && ticks==80) {
        scrHMGameplayCheck(player.can_walk&&player.can_spec&&!player.hm_portrait_frozen,"portrait restores player movement and skills");
        scrHMGameplayCheck(global.hm_camera_targets[player.index]==player,"camera returns to the player after the portrait");
        if(instance_exists(intro_bullet104)) scrHMGameplayCheck(!intro_bullet104.hm_portrait_frozen,"projectile is released after the portrait");
    }
    if(mode=="earlytank104" && ticks==10) {
        scrHMGameplayIsolate103();scrHMModSet("mod","options","intropan","0");UberCont.opt_bossintros=0;
        with(HMWorld) hm_bosses_titank_mod_gml_titank_create(other.player.x+80,other.player.y);
        tank_killed104=false;tank_time104=-1;
    }
    if(mode=="earlytank104" && ticks>10 && !tank_killed104) {
        var _tank=noone;with(CustomEnemy) if(name=="titank") {_tank=id;break;}
        if(instance_exists(_tank) && (_tank[$ "hm_feet_ready"]??false)) {
            scrHMGameplayCheck(array_length(_tank.hm_feet)==_tank.legs,"all leg receivers are tracked independently");
            for(var _i=0;_i<_tank.legs;++_i) _tank.hm_feet[_i].hp=0;
            tank_killed104=true;tank_time104=ticks;tank_body104=_tank;
        }
    }
    if(mode=="earlytank104" && ticks>10 && tank_killed104 && ticks==tank_time104+30) {
        scrHMGameplayCheck(!instance_exists(tank_body104)||tank_body104.hp<=0,"delayed intro cannot heal a tank whose legs died early");
    }
    if(mode=="earlytank104" && ticks==700) scrHMGameplayCheck(tank_killed104&&!instance_exists(tank_body104),"early simultaneous leg kills complete the real death sequence");
    if(mode=="unlocks104" && ticks==10) {
        var _old=GameCont.area;
        var _areas=["sewers","city","labs","jungle"],_races=[Race.Eyes,Race.Robot,Race.Steroids,Race.Chicken];
        for(var _i=0;_i<array_length(_areas);++_i) {
            scr_race_set_unlocked(_races[_i],false);GameCont.area=scrHMAreaResolve(_areas[_i]);
            with(player) scrUnlocksArea();
            scrHMGameplayCheck(scr_race_is_unlocked(_races[_i]),"entering extended "+_areas[_i]+" unlocks its original character");
        }
        GameCont.area=_old;
        scrHMGameplayCheck(scrHMLocFallback("Weapons:1:Name","PISTOL")==global.language_current[$ "Weapons:1:Name"],"stock keyed Chinese translation takes precedence");
        scrHMGameplayCheck(scrHMLocalize("TITANK")=="泰坦战车","new Hardmode text retains its translation");
    }
    if(mode=="storage104" && ticks==10) {
        var _old=game_directory+"migration-old/",_dest=game_directory+"migration-new/";
        directory_create(_old);directory_create(_dest);
        scrHMGameplayCheck(scrHMStorageWritable(_old)&&scrHMStorageWritable(_dest),"migration roots are writable");
        file_write(_old+"NuclearThrone.sav","{\"progress\":12}");
        if(file_exists(_dest+"NuclearThrone.sav")) file_delete(_dest+"NuclearThrone.sav");
        scrHMStorageMigrate(_old,_dest);
        scrHMGameplayCheck(file_read(_dest+"NuclearThrone.sav")==file_read(_old+"NuclearThrone.sav"),"valid private progress migrates to the new root");
        file_write(_dest+"NuclearThrone.sav","{\"progress\":99}");scrHMStorageMigrate(_old,_dest);
        scrHMGameplayCheck(json_parse(file_read(_dest+"NuclearThrone.sav")).progress==99,"valid imported destination is never overwritten by older progress");
        file_write(_dest+"savegame.dat","continued-run");file_write(_old+"savegame.dat","older-run");scrHMStorageMigrate(_old,_dest);
        scrHMGameplayCheck(file_read(_dest+"savegame.dat")=="continued-run","existing continuation data wins during migration");
    }
}

function scrHMGameplayRender104() {
    if(!surface_exists(application_surface)) return;
    if((mode=="water104"&&ticks==26)||(mode=="oasis104"&&ticks==15)
       ||(mode=="walls104"&&ticks==246)||(mode=="intro104"&&array_contains([12,20,35,60],ticks)))
        surface_save(application_surface,game_directory+mode+"-"+string(ticks)+".png");
}

function scrHMGameplayInput105() {
    if(HMGameplayTest.mode!="water105" || HMGameplayTest.ticks<11 || HMGameplayTest.ticks>105) return;
    KeyCont.moving[index]=1;KeyCont.precisemovement[index]=false;
    KeyCont.hold_east[index]=true;KeyCont.hold_west[index]=false;
    KeyCont.hold_nort[index]=false;KeyCont.hold_sout[index]=false;
    KeyCont.hold_spec[index]=false;KeyCont.hold_fire[index]=false;
}

function scrHMGameplayFrame105() {
    if(mode=="water105" && ticks>=12 && ticks<=100) {
        var _wet=scrHMWaterAt(player.x,player.y);
        scrHMGameplayCheck((player[$ "swimming"]??false)==_wet,"feet crossing restores swimming on the same rendered frame");
        scrHMGameplayCheck(player.image_alpha==(_wet?0:1),"full body and crop never remain together on the bank");
        if(_wet && ticks>20) scrHMGameplayCheck(abs(player.speed/timescale-2)<.1,"actual water movement stays at 2 pixels per logic tick at either rate");
    }
    if(mode=="crystal105" && ticks>=12 && ticks<=40) {
        var _n=0;
        with(HMBinding) if(hm_code==scrHMScriptRef(hm_enemies_mod_gml_bigcrystaltopdraw)) _n++;
        scrHMGameplayCheck(_n==1,"crystal top stays visible above walls on every physical frame without duplicate renderers");
    }
}

function scrHMGameplayRepairs105() {
    if(mode=="water105" && ticks==10) {
        scrHMGameplayIsolate103();
        with(SpiralCont) instance_destroy(id,false);
        for(var _i=0;_i<9;++_i) {
            var _f=instance_create(14000+32*_i,14000,Floor);
            _f.traction=_i<4?2:1;
            if(_i<4) _f.sprite_index=sprFloor4B;
        }
        HMWorld.hm_water_map=undefined;
        player.x=14016;player.y=14016;player.speed=0;player.can_walk=true;
        water_origin105=player.x;
    }
    if(mode=="water105" && ticks==55) {
        water_distance105=player.x-water_origin105;
        show_debug_message("HARDMODE WATER105 "+json_stringify({rate:rate,distance:water_distance105,speed:player.speed/timescale}));
        scrHMGameplayCheck(water_distance105>75&&water_distance105<100,"real held-input motion does not nearly stop in water");
    }
    if(mode=="water105" && ticks==105) {
        scrHMGameplayCheck(player.x>14140&&!player.swimming,"held movement crosses the bank and regains dry speed");
    }
    if(mode=="rogue105" && ticks==10) {
        scrHMGameplayIsolate103();scrHMModSet("mod","options","intropan","0");scrHMModSet("mod","options","bossportraits","0");
        with(Wall) if(distance_to_object(other.player)<200) instance_destroy(id,false);
        rogue105=hm_enemies_mod_gml_enemyrogue_create(player.x+64,player.y);
        with(rogue105) {intro=1;target=other.player;targetvisible=1;alrm1=0;alrm0=1000;walk=0;
            strike_x=x;strike_y=y+70;strike_d=0;}
        strike_seen105={};
    }
    if(mode=="rogue105" && ticks>=11&&ticks<32) {
        var _seen=strike_seen105;
        with(PopoExplosion) if(is_array(hitid) && hitid[1]=="IDPD STRIKE") _seen[$ string(id)]=true;
    }
    if(mode=="rogue105" && ticks==35) {
        scrHMGameplayCheck(array_length(variable_struct_get_names(strike_seen105))==7,"Rogue deploys all seven delayed strike explosions without sprite/sound type error");
        scrHMGameplayCheck(instance_exists(rogue105)&&rogue105.alrm1==-1,"strike coroutine finishes and returns to its cooldown");
    }
    if(mode=="crystal105" && ticks==10) {
        scrHMGameplayIsolate103();
        crystal105=hm_enemies_mod_gml_bigcrystal_create(player.x+48,player.y);
    }
    if(mode=="raven105" && ticks==10) {
        scrHMGameplayIsolate103();scrHMModSet("mod","options","intropan","0");scrHMModSet("mod","options","bossportraits","0");
        raven105=hm_bosses_ravenboss_mod_gml_ravenboss_create(player.x+160,player.y);
        flight_count105=0;land_count105=0;was_flying105=false;flight_age105=0;peak_age105=0;
    }
    if(mode=="raven105" && ticks>10) {
        if(raven105.flying) {
            if(!was_flying105) flight_count105++;
            flight_age105++;
            peak_age105=max(peak_age105,flight_age105);
            // A moving target used to be followed asymptotically forever.
            player.x+=3.5;player.y+=sin(ticks/20)*1.5;
        } else {
            if(was_flying105) land_count105++;
            flight_age105=0;
        }
        was_flying105=raven105.flying;
        if(ticks>300 && !raven105.flying && raven105.z==0 && ticks mod 180==0) raven105.alrm2=1;
        if(ticks mod 60==0) show_debug_message("HARDMODE RAVEN105 STATE "+json_stringify({tick:ticks,fly:raven105.flying,z:raven105.z,zspd:raven105.zspd,x:raven105.x,y:raven105.y,fx:raven105.flight_x,fy:raven105.flight_y,angry:raven105.angry,speed:raven105.speed,age:raven105[$ "hm_flight_age"],locked:raven105[$ "hm_flight_locked"]}));
        scrHMGameplayCheck(flight_age105<240,"giant bird completes its committed flight instead of chasing forever");
    }
    if(mode=="raven105" && ticks==1100) {
        show_debug_message("HARDMODE RAVEN105 "+json_stringify({flights:flight_count105,landings:land_count105,peak:peak_age105}));
        scrHMGameplayCheck(flight_count105>=2&&land_count105>=2,"actual liftoff, pursuit and landing repeat with a moving player");
    }
    if(mode=="walls105" && ticks==10) {
        var _n=0,_edge=0;
        with(Wall) if(self[$ "hm_interior_wall"]??false) {
            if(scrHMInteriorEdge105()) {_n++;scrHMGameplayCheck(position_meeting(x+8,y+8,Wall),"plain exterior cell keeps collision");}
            else _edge++;
        }
        scrHMGameplayCheck(_n>100&&_edge>0,"exterior plain wall fill coexists with textured boundary");
        var _f=instance_nearest(player.x,player.y,Wall);var _x=_f.x,_y=_f.y;
        scrWallDestroy(_f);
        var _near=instance_nearest(_x,_y,Wall);
        scrHMGameplayCheck(!scrHMInteriorEdgeAt105(_near),"breaking wall exposes a textured edge");
        var _fill=noone;with(Wall) if(self[$ "hm_interior_wall"]??false) {if(scrHMInteriorEdge105()) {_fill=id;break;}}
        var _fx=_fill.x,_fy=_fill.y;
        var _new=instance_create(_fx,_fy,Floor);
        scrHMGameplayCheck(instance_exists(_new)&&!position_meeting(_fx+8,_fy+8,Wall),"new structural floor carves synthetic collision without blocking a room or door");
        with(_new) scrHMGameplayCheck(!place_meeting(x,y,Wall),"all four fill cells under new floor are removed");
        var _authored=scrHMAuthoredWalls105();
        for(var _i=0;_i<array_length(_authored);++_i) scrHMGameplayCheck(!(_authored[_i][$ "hm_interior_wall"]??false),"placement enumeration excludes synthetic wall cells");
    }
    if(mode=="outside105" && ticks==10) {
        scrHMGameplayIsolate103();outside105=[];
        var _w=instance_furthest(player.x,player.y,Wall);
        for(var _i=0;_i<7;++_i) {
            var _type=[Raven,Grunt,Inspector,Shielder,EliteGrunt,EliteInspector,EliteShielder][_i];
            var _e=instance_create(_w.x+128+_i*20,_w.y,_type);
            array_push(outside105,_e);
        }
        flying105=instance_create(_w.x+160,_w.y-120,Raven);
        with(flying105) {targetx=other.player.x;targety=other.player.y;z=-32;instance_change(RavenFly,false);event_user(0);}
    }
    if(mode=="outside105" && ticks==50) {
        for(var _i=0;_i<array_length(outside105);++_i) {
            var _e=outside105[_i];
            scrHMGameplayCheck(instance_exists(_e)&&_e.hp>0,"outside walking enemies are recovered alive");
            with(_e) scrHMGameplayCheck(place_meeting(x,y,Floor)&&!place_meeting(x,y,Wall),"Raven and IDPD recover to collision-free floor");
        }
        with(flying105) scrHMGameplayCheck(object_index==Raven && position_meeting(x,y,Floor),"Raven emergency landing selects actual accessible floor");
    }
    if(mode=="palace105" && ticks==10) {
        var _count=0,_duplicates={};
        with(SmallGenerator) {
            var _key=string(x)+","+string(y);
            scrHMGameplayCheck(!(_duplicates[$ _key]??false),"generators do not stack at one nearest-floor position");
            _duplicates[$ _key]=true;_count++;
        }
        show_debug_message("HARDMODE GENERATORS105 "+json_stringify({generators:_count,walls:instance_number(Wall)}));
        scrHMGameplayCheck(_count<45,"static exterior collision does not multiply palace generators");
        scrHMGameplayIsolate103();
        palace_horror105=instance_create(player.x+90,player.y,HostileHorror);
    }
    if(mode=="palace105" && ticks==120) {
        scrHMGameplayCheck(palace_horror105.hp==16&&palace_horror105.max_hp==16,"ordinary palace Horror receives effective sixteen HP at creation");
        scrHMGameplayCheck(palace_horror105.sprite_index!=sprMutant11Idle&&palace_horror105.spr_idle==sprEnemyHorrorIdle,"every palace Horror keeps the enemy art");
        scrHMGameplayCheck(!instance_exists(HorrorBullet)&&palace_horror105.ammo==0,"natural palace Horror fires no radiation beam");
    }
    if(mode=="venuz105" && ticks==10) {
        var _sp=hm_enemies_mod_gml_VenuzSpawn_create(player.x,player.y,"floor",noone);
        scrHMGameplayCheck(_sp.image_blend==scrHMBackgroundColour105(),"Venuz floor spawner reads actual room background rather than an unset instance field");
    }
    if(mode=="dog105" && ticks==10) {
        scrHMGameplayIsolate103();scrHMModSet("mod","options","intropan","0");scrHMModSet("mod","options","bossportraits","0");
        dog105=instance_create(player.x+80,player.y,ScrapBoss);
        // This fixture isolates ricochets; boss1116 observes the full opening.
        with(dog105) {ammo=8;alarm[1]=1;intro=-2;morehp=1;introanimation=11;hm_dog_open1116=11;}
        dog_shot105=noone;dog_bounce105=false;
        instance_create(14064,14000,Wall);
    }
    if(mode=="dog105" && ticks>10 && ticks<25 && !instance_exists(dog_shot105)) {
        with(LHBouncer) if(self[$ "hm_bigdog_bullet"]??false) {other.dog_shot105=id;break;}
        if(instance_exists(dog_shot105)) {
            with(dog_shot105) {scrHMGameplayCheck(bounce,"Big Dog replacement starts with one ricochet");
                x=14032;y=14008;direction=0;speed=4*timescale;}
        }
    }
    if(mode=="dog105" && array_contains([11,15,20,30],ticks))
        show_debug_message("HARDMODE DOG105 STATE "+json_stringify({tick:ticks,base:instance_number(EnemyBullet1),bounce:instance_number(LHBouncer),shot:dog_shot105,alarm1:dog105.alarm[1],ammo:dog105.ammo,paused:UberCont.paused,area:GameCont.area,sub:GameCont.subarea}));
    if(mode=="dog105" && ticks>10 && instance_exists(dog_shot105) && !dog_shot105.bounce) {
        dog_bounce105=true;
        scrHMGameplayCheck(abs(angle_difference(dog_shot105.direction,180))<1,"real native wall collision reflects Big Dog bullet");
    }
    if(mode=="dog105" && ticks==40) scrHMGameplayCheck(dog_bounce105,"actual Big Dog firing completes a wall ricochet");
    if(mode=="font105" && ticks==10) {
        scrHMGameplayIsolate103();
        scrHMGameplayCheck(scrHMChinese(),"font regression executes in Simplified Chinese");
        font_renders105=0;intro_profile105=[];
    }
    if(mode=="font105" && ticks==20) {
        var _boss=instance_create(player.x+120,player.y-30,CustomObject);
        hm_bosses_bossintros_mod_gml_boss_trigger("BIG DOG",global.hm_module_vars[$ "mod:maincode"].Bigdogportrait,
            global.hm_module_vars[$ "mod:maincode"].Bigdogportraitfg,mskNone,_boss,60);
        portrait_task_tick105=global.hm_task_tick;
    }
    if(mode=="font105" && ticks>=22 && ticks<=35) {
        scrHMGameplayCheck(global.hm_task_tick==portrait_task_tick105,"world tasks remain paused beneath the portrait");
        var _start=get_timer();with(HMWorld) scrHMWorldStep();
        array_push(intro_profile105,get_timer()-_start);
    }
    if(mode=="font105" && ticks==80) {
        scrHMGameplayCheck(!instance_exists(HMWorld.hm_portrait_active)&&!player.hm_portrait_frozen,"portrait releases its world owner and player");
        scrHMGameplayCheck(global.hm_task_tick>portrait_task_tick105,"world resumes after the cinematic");
        scrHMGameplayCheck(font_renders105>=30,"paused and portrait hooks repeatedly preserve Chinese drawing state");
        array_sort(intro_profile105,true);
        show_debug_message("HARDMODE INTRO105 PROFILE "+json_stringify({median_us:intro_profile105[array_length(intro_profile105) div 2],samples:array_length(intro_profile105)}));
    }
    if(mode=="scorpion105" && ticks==10) {
        scrHMGameplayIsolate103();scrHMModSet("mod","options","bossoutros","1");
        scorpion105=hm_bosses_scorpionboss_mod_gml_scorpionboss_create(player.x+100,player.y);scorpion105.intro=1;
        scorpion_burst105=false;scorpion_wave105=false;scorpion_paused105=false;
    }
    if(mode=="scorpion105" && ticks==30) {
        scr_hit(scorpion105,100000,HitId.Player);scorpion_clock105=global.hm_task_tick;
    }
    if(mode=="scorpion105" && ticks>30) {
        if(instance_exists(HMWorld.hm_portrait_active)) scorpion_paused105=true;
        var _elapsed=global.hm_task_tick-scorpion_clock105;
        // Sample the first burst as soon as it appears. Its shots already
        // leave the arena by elapsed 25; the cinematic freezes the scheduler,
        // so wall-clock test ticks cannot stand in for this active timeline.
        var _count=0;with(EnemyBullet2) if(self[$ "fakeEnemyBullet"]??false) _count++;
        if(_count>200) scorpion_burst105=true;
        var _wave=false;with(EnemyBullet2) if(self[$ "fancy"]??false) _wave=true;
        if(_wave) scorpion_wave105=true;
        if(ticks mod 20==0) {
            var _fake=0,_fancy=0;
            with(EnemyBullet2) {if(self[$ "fakeEnemyBullet"]??false) _fake++;if(self[$ "fancy"]??false) _fancy++;}
            show_debug_message("HARDMODE SCORPION105 STATE "+json_stringify({tick:ticks,elapsed:_elapsed,fake:_fake,fancy:_fancy,paused:UberCont.paused,intro:HMWorld.hm_portrait_active,burst_seen:scorpion_burst105,wave_seen:scorpion_wave105}));
        }
    }
    if(mode=="scorpion105" && ticks==230) {
        scrHMGameplayCheck(scorpion_paused105,"actual loop scorpion death enters its cinematic");
        scrHMGameplayCheck(scorpion_burst105&&scorpion_wave105,"both delayed death bursts resume after the cinematic");
    }
}

function scrHMInteriorEdgeAt105(_wall) {var _result=false;with(_wall) _result=scrHMInteriorEdge105();return _result;}

function scrHMGameplayRender105() {
    if(!surface_exists(application_surface)) return;
    if(mode=="font105" && ticks>=11 && ticks<=60) {
        draw_set_font(global.language_font_default);draw_set_color(c_white);draw_set_alpha(.8);
        draw_set_halign(fa_left);draw_set_valign(fa_top);
        var _paused=UberCont.paused;
        if(ticks<20) UberCont.paused=true;
        with(HMWorld) scrHMDrawHooks105(false);
        UberCont.paused=_paused;
        scrHMGameplayCheck(draw_get_font()==global.language_font_default && draw_get_color()==c_white
            && draw_get_alpha()==.8 && draw_get_halign()==fa_left&&draw_get_valign()==fa_top,"pause hook restores complete Chinese text state");
        with(HMWorld) scrHMDrawHooks105(true);
        scrHMGameplayCheck(draw_get_font()==global.language_font_default,"boss GUI hook does not leak the Latin title font");
        draw_set_alpha(1);draw_text_nt(view_xview+12,view_yview+30,"暂停游戏 继续游戏 设置 巨型犬");
        font_renders105++;
    }
    if((mode=="walls105"&&ticks==12)||(mode=="crystal105"&&ticks>=15&&ticks<=17)
        ||(mode=="water105"&&array_contains([30,70,100],ticks))
        ||(mode=="font105"&&array_contains([14,30,55],ticks)))
        surface_save(application_surface,game_directory+mode+"-"+string(ticks)+"-"+string(age)+".png");
}

// Exercise live simulation and rendering. Profiling includes normal Step,
// native collision events and Draw, with the game running and unpaused.
function scrHMGameplayRepairs106() {
    if(mode=="profile106" && ticks==10) {
        frame_samples106=[];
        profile_walls106=instance_number(Wall);
        profile_actors106=instance_number(enemy);
    }
    if(mode=="profile106" && ticks==165) {
        var _samples=frame_samples106;array_sort(_samples,true);
        show_debug_message("HARDMODE FRAME106 "+json_stringify({area:GameCont.area,sub:GameCont.subarea,
            rate:rate,walls:profile_walls106,actors:profile_actors106,samples:array_length(_samples),
            median_us:_samples[array_length(_samples) div 2],p95_us:_samples[floor(array_length(_samples)*.95)]}));
    }
    if(mode=="attack106" && ticks==10) {
        scrHMGameplayIsolate103();
        current_frame=floor(current_frame)+.5;
        // Open a clear, stable test lane; use the actual on_step callbacks,
        // AI timers and projectile creation, rather than directly firing.
        for(var _i=0;_i<16;++_i) for(var _j=0;_j<6;++_j) instance_create(14000+32*_i,14000+32*_j,Floor);
        player.x=14032;player.y=14096;
        attack106=[];attack_seen106={};attack_cooldowns106={};attack_fires106={};
        var _names=["Molefish","Molesarge","Minigunner","Chick"];
        for(var _i=0;_i<array_length(_names);++_i) {
            var _e=scrHMModCall("mod","enemies",_names[_i]+"_create",14128+(_i mod 4)*64,14032+(_i div 4)*96);
            array_push(attack106,_e);
        }
        show_debug_message("HARDMODE COLLISION106 "+json_stringify({none:noone,clear:collision_line(14032,14096,14128,14032,Wall,0,0),
            negated:!collision_line(14032,14096,14128,14032,Wall,0,0)}));
    }
    if(mode=="attack106" && ticks>10) {
        player.x=14032;player.y=14096;player.speed=0;
        var _seen=attack_seen106;
        with(projectile) if(instance_exists(self[$ "creator"]??noone)) _seen[$ string(creator)]=true;
        with(Effect) if((self[$ "name"]??"")=="venuzpistoltrail" && instance_exists(creator)) _seen[$ string(creator)]=true;
        for(var _i=0;_i<array_length(attack106);++_i) {
            var _e=attack106[_i],_key=string(_e);
            var _last=attack_cooldowns106[$ _key]??_e.alrm1;
            if(_e.alrm1>_last+15) attack_fires106[$ _key]=(attack_fires106[$ _key]??0)+1;
            attack_cooldowns106[$ _key]=_e.alrm1;
        }
        if(ticks mod 100==0) {
            var _state=[];
            for(var _i=0;_i<array_length(attack106);++_i) {
                var _e=attack106[_i];
                if(instance_exists(_e)) array_push(_state,[_e.name,_e.targetvisible,_e[$ "alrm1"],_seen[$ string(_e)]??false,_e.x,_e.y,_e.target,_e[$ "firing"],attack_fires106[$ string(_e)]??0]);
            }
            show_debug_message("HARDMODE ATTACK106 "+json_stringify(_state));
            show_debug_message("HARDMODE SHOTS106 "+json_stringify({effects:instance_number(Effect),bullets:instance_number(Bullet1),seen:attack_seen106}));
        }
    }
    if(mode=="attack106" && ticks==1190) {
        for(var _i=0;_i<array_length(attack106);++_i) {
            var _e=attack106[_i];
            scrHMGameplayCheck(attack_seen106[$ string(_e)]??false,"Venus "+_e.name+" creates real projectiles or visible shot trails with its own creator ID");
        }
    }
    if(mode=="natural106") {
        if(ticks==10) natural_shots106=false;
        if(ticks==90) with(enemy) hp=0;
        if(ticks==450) {
            var _tank=noone;with(CustomEnemy) if(name=="titank") _tank=id;
            scrHMGameplayCheck(instance_exists(_tank),"natural Titank entrance completes");
            var _live=0;for(var _i=0;_i<_tank.legs;++_i) if(instance_exists(_tank.hm_feet[_i])&&_tank.hm_feet[_i].hp>0) _live++;
            show_debug_message("HARDMODE NATURAL106 "+json_stringify({legs:_tank.legs,live:_live,hp:_tank.hp,x:_tank.x,y:_tank.y,z:_tank.z,tasks:array_length(global.hm_tasks)}));
            scrHMGameplayCheck(_live==4,"all four natural Titank receivers survive entrance and portrait");
            player.x=_tank.x+80;player.y=_tank.y+100;
        }
        if(ticks==900) {
            var _state=[];with(CustomEnemy) if(name=="titank") array_push(_state,[x,y,z,attacking,hp,foot_hp]);
            show_debug_message("HARDMODE NATURAL106 END "+json_stringify(_state));
            scrHMGameplayCheck(natural_shots106,"natural Titank fires actual projectiles after entrance and portrait");
        }
        if(ticks>450) with(projectile) if(is_array(hitid) && array_length(hitid)>1 && hitid[1]=="Titank") other.natural_shots106=true;
    }
    if(mode=="hunter106" && ticks==10) {
        scrHMGameplayIsolate103();
        for(var _i=0;_i<16;++_i) for(var _j=0;_j<12;++_j) instance_create(14000+32*_i,14000+32*_j,Floor);
        player.x=14064;player.y=14192;
        hunter106=instance_create(14160,14192,LilHunter);hunter106.team=3;
        hunter_idpd106=false;hunter_fire106=false;hunter_native106=0;
    }
    if(mode=="hunter106" && ticks>10 && ticks<85) {
        // Fire the native attack event at both ranges; the original MOD's
        // normal world hook must convert those shots on its following tick.
        if(ticks mod 3==0) {
            with(hunter106) {
                if(object_index!=LilHunter) instance_change(LilHunter,false);
                x=other.player.x+(other.ticks<45?96:160);y=other.player.y;
                speed=0;forceliftoff=false;walk=0;alarm[1]=-1;
                event_perform(ev_alarm,1);
                alarm[1]=-1;
            }
            hunter_native106+=instance_number(EnemyBullet1)+instance_number(LHBouncer);
        } else {
            if(instance_exists(IDPDBullet)) hunter_idpd106=true;
            with(TrapFire) if(sprite_index==sprFireLilHunter && team==3) other.hunter_fire106=true;
        }
    }
    if(mode=="hunter106" && ticks==85) {
        show_debug_message("HARDMODE HUNTER106 "+json_stringify({native:hunter_native106,idpd:hunter_idpd106,fire:hunter_fire106}));
        scrHMGameplayCheck(hunter_native106>0,"native Lil Hunter emits its real attack events");
        scrHMGameplayCheck(hunter_idpd106&&hunter_fire106,"MOD converts native attacks into IDPD bullets and Hunter flames");
    }
    if(mode=="contracts106" && ticks==10) {
        scrHMGameplayIsolate103();
        GameCont.area=scrHMAreaResolve("HQ");
        var _portal=instance_create(player.x+48,player.y,Portal);
        scrHMGameplayCheck(_portal.type==2,"police HQ exit is blue");
        instance_destroy(_portal,false);
        GameCont.area=scrHMAreaResolve("city");
        var _bandit=instance_create(player.x+48,player.y,Bandit);
        scrHMGameplayCheck(_bandit.spr_idle==sprSnowBanditIdle,"native city bandit wears snow art");
        var _custom=hm_enemies_mod_gml_elitebandit_create(player.x+64,player.y,1);
        scrHMGameplayCheck(_custom.spr_idle==sprSnowBanditIdle,"custom armed city bandit wears snow art");
        GameCont.area=scrHMAreaResolve("venuz");
        var _car=hm_props_mod_gml_VenuzCar_create(player.x+80,player.y,0);
        scrHMGameplayCheck(instance_exists(_car),"VenuzCar reads the real background color");
        var _receiver=instance_create(player.x,player.y,CustomEnemy);_receiver.sprite_index=-1;
        with(_receiver) scrHMGameplayCheck(!scrHMSwimSprite106(),"invisible logical receiver skips invalid sprite dimensions");
        var _list=ds_list_create();scrHMWeaponList(_list,6,3);
        scrHMGameplayCheck(ds_list_size(_list)>0,"goto low-hardness weapon range remains nonempty");
        for(var _i=0;_i<ds_list_size(_list);++_i) scrHMGameplayCheck(sprite_exists(scrHMWeaponSprite(_list[| _i])),"goto prop weapons resolve to real sprites");
        ds_list_destroy(_list);
    }
    if(mode=="packed106" && ticks==10) {
        scrHMGameplayIsolate103();
        var _block=scrHMFillBlock106(15008,15008,64,64);
        for(var _i=0;_i<4;++_i) for(var _j=0;_j<4;++_j)
            scrHMGameplayCheck(position_meeting(15016+_i*16,15016+_j*16,Wall),"packed wall retains every collision cell");
        instance_create(15024,15024,Floor);
        var _hole=0,_solid=0,_textured=0;
        for(var _i=0;_i<4;++_i) for(var _j=0;_j<4;++_j) {
            var _open=(_i>=1&&_i<=2&&_j>=1&&_j<=2);
            var _wall=collision_point(15016+_i*16,15016+_j*16,Wall,false,false);
            scrHMGameplayCheck(instance_exists(_wall)!=_open,"new floor removes exactly its four packed collision cells");
            if(instance_exists(_wall)) with(_wall) {if(!scrHMPlainWall106()) _textured++;}
        }
        scrHMGameplayCheck(_textured==12,"new floor exposes a textured boundary around compact exterior");
        var _break=scrHMFillBlock106(15200,15008,64,64);
        with(_break) scrWallDestroy(id);
        scrHMGameplayCheck(position_meeting(15208,15016,FloorExplo),"native destruction materializes and opens one packed cell");
        scrHMGameplayCheck(position_meeting(15256,15064,Wall),"native destruction preserves distant collision in the same packed block");
        bank_test106=scrHMFillBlock106(15408,15008,64,64);
        with(instance_create(15416,15016,PortalClear)) {hm_water_clear=true;scrHMSewerBank(other.bank_test106);}
        var _intact=0,_broken=0;
        with(FloorExplo) if(x>=15408&&x<15472&&y>=15008&&y<15072) {
            if(sprite_index==sprFloor2&&image_index==0) _intact++;else _broken++;
        }
        scrHMGameplayCheck(_intact>0&&_broken==0,"split sewer bank uses intact floors at each new cell");
    }
    if(mode=="throne106" && ticks==10) {
        var _tagged=0;with(Floor) if(self[$ "nokill"]??false) _tagged++;
        show_debug_message("HARDMODE THRONE106 "+json_stringify({tagged:_tagged,floors:instance_number(Floor),walls:instance_number(Wall),
            throne:instance_number(NothingInactive),player_x:player.x,player_y:player.y}));
        scrHMGameplayCheck(_tagged==1 && instance_number(NothingInactive)==1,"throne has exactly one retained seed and one boss");
        scrHMGameplayCheck(!TopCont.darkness,"throne does not inherit darkness from an even custom area ID");
    }
    if(mode=="goto106" && ticks==10) scrHMGameplayCheck(GameCont.hard==0 && instance_number(Floor)>5,"goto snow stage populates successfully at initial hardness zero");
    if(mode=="titank106" && ticks==10) {
        scrHMGameplayIsolate103();
        for(var _i=0;_i<14;++_i) for(var _j=0;_j<14;++_j) instance_create(14000+32*_i,14000+32*_j,Floor);
        player.x=14048;player.y=14048;
        with(HMWorld) hm_bosses_titank_mod_gml_titank_create(14224,14224);
    }
    if(mode=="titank106" && ticks mod 100==0) {
        with(CustomEnemy) if(name=="titank") {
            var _state=[];
            for(var _i=0;_i<legs;++_i) array_push(_state,[foot_hp[_i],hm_feet[_i],instance_exists(hm_feet[_i])]);
            show_debug_message("HARDMODE TITANK106 "+json_stringify({tick:other.ticks,feet:_state,hp:hp,z:z,attack:attacking,
                tasks:array_length(global.hm_tasks),x:x,y:y,weapon:instance_number(projectile),frozen:self[$ "frozen"]??false}));
        }
    }
}

function scrHMGameplayRender106() {
    if(mode=="profile106" && ticks>15 && ticks<160) array_push(frame_samples106,get_timer()-hm_frame_start106);
    if(array_contains(["profile106","throne106","attack106"],mode) && ticks==80 && surface_exists(application_surface))
        surface_save(application_surface,game_directory+mode+"-"+string(GameCont.area)+"-"+string(GameCont.subarea)+".png");
}

// Automated progression through real doors, elevators and boss callbacks.
// The driver positions the player at interaction/combat waypoints and uses
// real native bullet collisions. It never assigns an area, opens a door,
// destroys a blocker, sets enemy HP or calls room_restart to advance.
function scrHMVenusShoot106(_target,_damage=1000) {
    if(!instance_exists(_target)) return;
    with(instance_create(_target.x,_target.y,Bullet1)) {
        team=team_player;creator=HMGameplayTest.player;hitid=HitId.Player;
        damage=_damage;speed=0;image_alpha=0;
    }
}

function scrHMVenusDoorPoint106(_door) {
    var _px=_door.x+16,_py=_door.y,_near=false;
    with(CustomObject) if(name=="star"&&point_distance(x,y,_door.x,_door.y)<96) _near=true;
    if(!_near) {player.x=_px;player.y=_py;player.speed=0;return;}
    var _points=[[16,0],[-16,0],[0,16],[0,-16],[12,12],[-12,12],[12,-12],[-12,-12],[0,0]];
    var _best=-1,_pla=player;
    for(var _i=0;_i<array_length(_points);++_i) {
        var _x=_door.x+_points[_i][0],_y=_door.y+_points[_i][1],_score=1000000;
        _pla.x=_x;_pla.y=_y;
        var _contact=false,_blocked=false;with(_door) _contact=distance_to_object(_pla)<=16;
        with(_pla) _blocked=place_meeting(x,y,Wall)||place_meeting(x,y,InvisiWall);
        if(!_contact||_blocked) continue;
        with(CustomObject) if(name=="star"||name=="VenuzElevator") _score=min(_score,point_distance(x,y,_x,_y));
        if(_score>_best) {_best=_score;_px=_x;_py=_y;}
    }
    player.x=_px;player.y=_py;player.speed=0;
}

function scrHMVenusPark106() {
    if(is_undefined(self[$ "venus_park106"])) {
        var _avoid=[];
        with(CustomObject) if(name=="VenuzElevator"||name=="star") array_push(_avoid,[x,y]);
        with(CustomEnemy) if(name=="ratboss"||name=="ratbosssleep") array_push(_avoid,[x,y]);
        var _best=-1,_point=[player.x,player.y];
        with(Floor) if(x>=0&&y>=0&&x<4096&&y<4096) {
            var _score=1000000;
            for(var _i=0;_i<array_length(_avoid);++_i) _score=min(_score,point_distance(x+16,y+16,_avoid[_i][0],_avoid[_i][1]));
            if(_score>_best) {_best=_score;_point=[x+16,y+16];}
        }
        venus_park106=_point;
    }
    player.x=venus_park106[0];player.y=venus_park106[1];player.speed=0;
}

function scrHMGameplayVenus106() {
    if(!variable_instance_exists(id,"venus_path106")) {
        venus_path106=mode=="venusyc109"?[401,12]:(mode=="venus106"?[1,2,3,4,5,6,7,8,9,10,11,12]:[1,2,3,100,4,5,6,200,7,8,9,300,10,11,400,401,12]);
        var _start=0;for(var _i=0;_i<array_length(venus_path106);++_i) if(venus_path106[_i]==GameCont.subarea) {_start=_i;break;}
        if(_start>0) {
            var _trim=[];for(var _i=_start;_i<array_length(venus_path106);++_i) array_push(_trim,venus_path106[_i]);
            venus_path106=_trim;
        }
        venus_index106=-1;venus_sub106=-999;venus_phase106="settle";
        venus_age106=0;venus_phase_age106=0;venus_doors106=0;
        venus_shots106=0;venus_rooms106=[];venus_types106={};
        venus_air106=false;venus_ground106=false;venus_air_hit106=false;
        venus_air_shots106=false;venus_ground_shots106=false;venus_car106=noone;
        venus_air_counters106={};venus_air_projectiles106=false;
        venus_exit_room106=-1;venus_clear106=false;
    }
    GameCont.skillpoints=0;GameCont.ultrapoints=0;GameCont.crownpoints=0;
    // Keep combat waypoints stable under enemy knockback. Enemy damage and
    // AI still run normally; this driver does not test player survivability.
    player.nexthurt=current_frame+3;
    if(GameCont.area!=scrHMAreaResolve("venuz")) {
        scrHMGameplayCheck(venus_index106==array_length(venus_path106)-1,"Venus exit follows every expected stage");
        // Source sets junkyard/subarea=4 before BigPortal. Its normal
        // area_transit then advances to 3-5 in the newly generated room.
        if(venus_exit_room106<0) venus_exit_room106=route_rooms;
        var _ready=player.can_walk&&player.visible&&player.image_alpha>0&&!(player[$ "hm_portrait_frozen"]??false);
        if(route_rooms>venus_exit_room106 && room_ticks>=90 && (_ready||room_ticks>=600)) {
            scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("junkyard")&&GameCont.subarea==5,"Venus car returns through the source transition to junkyard 3-5");
            show_debug_message("HARDMODE VENUS106 RETURN "+json_stringify({ticks:room_ticks,floors:instance_number(Floor),walk:player.can_walk,visible:player.visible,alpha:player.image_alpha,portrait:player[$ "hm_portrait_frozen"],z:player.z,canfly:player.canfly}));
            scrHMGameplayCheck(instance_number(Floor)>5&&_ready,"return transition restores a visible playable character after the normal entry/boss presentation");
            var _boss_evidence={air_seen:venus_air106,ground_seen:venus_ground106,air_attacked:venus_air_shots106,
                ground_attacked:venus_ground_shots106,air_projectiles:venus_air_projectiles106,test_air_damage:venus_air_hit106};
            show_debug_message("HARDMODE VENUS106 BOSS EVIDENCE "+json_stringify(_boss_evidence));
            scrHMGameplayCheck(venus_air106&&venus_ground106&&venus_air_shots106&&venus_ground_shots106,"both natural Gun God phases attack before defeat: "+json_stringify(_boss_evidence));
            show_debug_message("HARDMODE VENUS106 COMPLETE "+json_stringify({path:venus_path106,rooms:venus_rooms106,doors:venus_doors106,enemy_shot_frames:venus_shots106,types:venus_types106,rate:rate,boss:_boss_evidence}));
            goal_ticks=ticks;
        }
        return;
    }
    if(mode=="venus106" && scrHMModGet("area","venuz","secrets")!=0)
        throw "Main Venus driver touched a star: "+json_stringify({sub:GameCont.subarea,phase:venus_phase106,x:player.x,y:player.y});
    var _sub=GameCont.subarea;
    if(_sub!=venus_sub106) {
        show_debug_message("HARDMODE VENUS106 TRANSIT "+json_stringify({observed:_sub,previous:venus_sub106,phase:venus_phase106,index:venus_index106+1,path:venus_path106,secrets:scrHMModGet("area","venuz","secrets")}));
        if(venus_index106>=0) {
            scrHMGameplayCheck(venus_clear106||(venus_sub106==300&&venus_phase106=="clear"),"previous Venus stage cleared through combat before elevator use");
            array_push(venus_rooms106,{sub:venus_sub106,ticks:venus_age106});
        }
        venus_index106++;
        scrHMGameplayCheck(venus_index106<array_length(venus_path106)&&_sub==venus_path106[venus_index106],"natural Venus elevator reaches the next expected stage, got "+string(_sub)+" at index "+string(venus_index106));
        venus_sub106=_sub;venus_age106=0;venus_phase_age106=0;
        venus_phase106="settle";venus_clear106=false;venus_door106=noone;
        venus_park106=undefined;
        show_debug_message("HARDMODE VENUS106 STAGE "+json_stringify({sub:_sub,floors:instance_number(Floor),walls:instance_number(Wall),rate:rate}));
    }
    venus_age106++;venus_phase_age106++;
    if(venus_age106>6000) throw "Venus stage stalls: "+string(_sub)+" phase="+venus_phase106;
    // The source boss can attack and leave its aircraft during the normal
    // arrival interval. Observe from creation, including those settle ticks.
    // Its attackchange decrements only after emitting a real burst. Count
    // that as well as surviving projectiles: a rocket can hit a wall before
    // this End Step observer runs, especially between 60 FPS logic ticks.
    if(_sub==12) {
        with(CustomEnemy) if(name=="GunGod") {
            if(!other.venus_air106) show_debug_message("HARDMODE VENUS106 AIR FIRST "+json_stringify({age:other.venus_age106,hp:hp,attackchange:attackchange,phase:other.venus_phase106}));
            other.venus_air106=true;
            var _key=string(id),_last=other.venus_air_counters106[$ _key]??25;
            if(attackchange!=_last) {
                if(!other.venus_air_shots106) show_debug_message("HARDMODE VENUS106 AIR BURST "+json_stringify({age:other.venus_age106,before:_last,after:attackchange,phase:other.venus_phase106}));
                other.venus_air_shots106=true;
            }
            other.venus_air_counters106[$ _key]=attackchange;
        }
        with(projectile) if(instance_exists(self[$ "creator"]??noone)) {
            var _source=creator;
            if(instance_is(_source,CustomEnemy)&&(_source[$ "name"]??"")=="GunGod") {
                other.venus_air_projectiles106=true;other.venus_air_shots106=true;
            }
        }
        with(CustomEnemy) if(name=="gungod") {
            if(!other.venus_ground106) show_debug_message("HARDMODE VENUS106 GROUND FIRST "+json_stringify({age:other.venus_age106,hp:hp,phase:other.venus_phase106}));
            other.venus_ground106=true;
            if(ammo<255) other.venus_ground_shots106=true;
        }
    }
    with(enemy) if((self[$ "name"]??"")!="portalblocker") other.venus_types106[$ object_get_name(object_index)+":"+(self[$ "name"]??"")]=true;
    with(projectile) if(team!=team_player) {
        other.venus_shots106++;
    }
    if(venus_phase106=="settle" && venus_phase_age106>=90) {
        if(mode=="venusyc109") {
            if(_sub==401) {
                scrHMGameplayCheck(instance_number(YungVenuzCouch)==1,"Y.C secret lounge legitimately creates the seated YV");
                with(GiantWeaponChest) {instance_create(x,y,ChestOpen);instance_destroy(id,false);}
            } else if(_sub==12) {
                scrHMGameplayCheck(!instance_exists(YungVenuzCouch)&&!instance_exists(ChestOpen),"actual lounge elevator removes seated YV and opened chest art before final boss");
            }
        }
        scrHMGameplayCheck(instance_number(Floor)>5&&!TopCont.darkness,"Venus stage is populated and has no false darkness");
        var _song=(_sub<=3||_sub==100)?"gungodz02":((_sub<=6||_sub==200)?"gungodz03":((_sub<=9||_sub==300)?"gungodz04":(_sub==12?"gungodz07":"gungodz06")));
        if(venus_path106[0]==1 || venus_index106>0) scrHMGameplayCheck(audio_is_playing(custom_sound_check(scrHMModGet("area","venuz",_song))),"Venus stage retains its expected source music while muted");
        with(WepPickup) scrHMGameplayCheck(sprite_index==scrHMWeaponSprite(wep),"Venus weapon pickup retains its actual weapon art");
        var _packed=0;with(Wall) if(self[$ "hm_interior_wall"]??false) _packed++;
        show_debug_message("HARDMODE VENUS106 TERRAIN "+json_stringify({sub:_sub,packed:_packed,walls:instance_number(Wall)}));
        scrHMGameplayCheck(_packed==0&&instance_number(Floor)>5&&instance_number(Wall)>0,
            "Venus elevator preserves authored geometry without an extra synthetic collision ring");
        if(surface_exists(application_surface)) surface_save(application_surface,game_directory+"venus-stage-"+string(_sub)+".png");
        venus_phase106=_sub==12?"bossair":"doors";venus_phase_age106=0;
    }
    if(venus_phase106=="doors") {
        var _door=noone,_number=100000;
        with(CustomObject) if(name=="door" && (self[$ "open"]??-999)==0 && number<_number) {_door=id;_number=number;}
        if(instance_exists(_door)) {
            venus_door106=_door;scrHMVenusDoorPoint106(_door);
            venus_phase106="doorwait";venus_phase_age106=0;
        } else {venus_phase106="clear";venus_phase_age106=0;}
    }
    if(venus_phase106=="doorwait") {
        if(instance_exists(venus_door106) && venus_door106.open==0) {
            scrHMVenusDoorPoint106(venus_door106);
            if(venus_phase_age106>90) throw "Venus door does not react to player contact: "+json_stringify({sub:_sub,door:[venus_door106.x,venus_door106.y,venus_door106.number],player:[player.x,player.y],rate:rate});
        } else if(venus_phase_age106>=75) {
            venus_doors106++;venus_phase106="doors";venus_phase_age106=0;
        }
    }
    if(venus_phase106=="clear") {
        scrHMVenusPark106();
        if(venus_phase_age106 mod 15==0) with(enemy) if((self[$ "name"]??"")!="portalblocker" && hp>0) scrHMVenusShoot106(id);
        var _remaining=0;with(enemy) if((self[$ "name"]??"")!="portalblocker"&&hp>0) _remaining++;
        if(_remaining==0 && venus_phase_age106>=120) {
            venus_clear106=true;venus_phase106="star";venus_phase_age106=0;
        }
    }
    if(venus_phase106=="star") {
        var _star=noone;
        if(mode=="venussecrets106") with(CustomObject) if(name=="star") {_star=id;break;}
        if(instance_exists(_star)) {player.x=_star.x;player.y=_star.y;player.speed=0;}
        else {venus_phase106="exit";venus_phase_age106=0;}
    }
    if(venus_phase106=="exit") {
        var _elevator=noone;with(CustomObject) if(name=="VenuzElevator") {_elevator=id;break;}
        if(instance_exists(_elevator)) {
            player.x=_elevator.x+16;player.y=_elevator.y+16;player.speed=0;
        } else if(venus_phase_age106>180) throw "Venus cleared stage has no elevator: "+string(_sub);
    }
    if(venus_phase106=="bossair") {
        var _boss=noone;with(CustomEnemy) if(name=="GunGod") {_boss=id;break;}
        if(instance_exists(_boss)) {
            venus_air106=true;
            if(venus_phase_age106>=240 && venus_air_shots106 && !venus_air_hit106) {scrHMVenusShoot106(_boss,1200);venus_air_hit106=true;}
        }
        var _ground=noone;with(CustomEnemy) if(name=="gungod") {_ground=id;break;}
        if(instance_exists(_ground)) {venus_ground106=true;venus_phase106="bossground";venus_phase_age106=0;}
    }
    if(venus_phase106=="bossground") {
        var _boss=noone;with(CustomEnemy) if(name=="gungod") {_boss=id;break;}
        if(instance_exists(_boss)) {
            if(_boss.ammo<255) venus_ground_shots106=true;
            player.x=_boss.x+72;player.y=_boss.y;player.speed=0;
            if(venus_phase_age106>240&&venus_ground_shots106&&venus_phase_age106 mod 15==0) scrHMVenusShoot106(_boss,300);
        } else {
            venus_phase106="carwait";venus_phase_age106=0;venus_clear106=true;
            scrHMGameplayCheck(venus_ground106,"ground phase existed before its death creates an escape car");
        }
    }
    if(venus_phase106=="carwait" || venus_phase106=="drive") {
        if(!instance_exists(venus_car106)) with(CustomObject) if(name=="VenuzCar") {other.venus_car106=id;break;}
        if(instance_exists(venus_car106)) {
            var _car=venus_car106;
            if(venus_phase106=="carwait" && _car.z<17) {
                player.x=_car.x;player.y=_car.y;player.speed=0;
                KeyCont.press_pick[player.index]=true;
                with(_car) with(id) scrHMActorCallback("on_step");
                KeyCont.press_pick[player.index]=false;
                scrHMGameplayCheck(_car.driver==player.index,"normal interact input enters the natural escape car");
                venus_exit_room106=route_rooms;
                venus_phase106="drive";venus_phase_age106=0;
            }
            if(venus_phase106=="drive") {
                KeyCont.hold_nort[player.index]=true;
                with(_car) with(id) scrHMActorCallback("on_step");
                KeyCont.hold_nort[player.index]=false;
            }
        }
    }
    if(venus_age106 mod 300==0) {
        var _actors=[];with(enemy) if((self[$ "name"]??"")!="portalblocker") array_push(_actors,[object_get_name(object_index),self[$ "name"],hp,x,y]);
        show_debug_message("HARDMODE VENUS106 PROGRESS "+json_stringify({sub:_sub,phase:venus_phase106,ticks:venus_age106,actors:_actors,doors:venus_doors106}));
    }
}

function scrHMGameplayLane107() {
    scrHMGameplayIsolate103();HMWorld.hm_portrait_active=noone;
    player.frozen=false;player.hm_portrait_frozen=false;
    player.can_walk=true;player.can_pick=true;player.can_spec=true;
    for(var _i=0;_i<16;++_i) for(var _j=0;_j<12;++_j)
        instance_create(14000+_i*32,14000+_j*32,Floor);
    player.x=14064;player.y=14160;player.speed=0;
}

function scrHMGameplayReviveBinding107(_record,_remember=false) {
    var _body=_record.body,_count=0,_timer=noone,_expected=GameCont.loops>=3?1:0;
    scrHMGameplayCheck(instance_exists(_body) && instance_is(_body,Corpse),
        "each lethally hit police target retains its actual corpse until the native revival");
    if(!instance_exists(_body)) return;
    with(WantRevivePopoFreak) {
        var _native=self[$ "hm_corpse107"]??noone,_mod=self[$ "hm_police_corpse"]??noone;
        if(_native==_body || _mod==_body) {_count++;_timer=id;}
    }
    scrHMGameplayCheck(_count==_expected,
        "each actual police corpse owns exactly one late-loop timer and none before Loop3");
    if(_expected && _count==1) {
        scrHMGameplayCheck(_timer.hm_corpse107==_body && _timer.hm_police_corpse==_body
            && (_body[$ "hm_police_revive_once"]??false),
            "native and imported revival aliases point to the same once-marked corpse");
        if(_remember) _record.timer=_timer;
        else scrHMGameplayCheck(_record.timer==_timer,
            "corpse movement never creates or substitutes a second revival timer");
        // This observer runs in End Step, after corpse physics. The scanner
        // runs once per 30 Hz logic tick; at 60 Hz two physical steps have
        // elapsed, so speed is pixels per half-tick rather than per scan.
        var _logic_travel=_body.speed/max(timescale,.001);
        scrHMGameplayCheck(point_distance(_timer.x,_timer.y,_body.x,_body.y)<=max(1,_logic_travel+1),
            "the original revival timer follows within its single logical tick of actual corpse travel");
    }
}

function scrHMGameplayRepairs107() {
    if(mode=="trail107" && ticks==10) {scrHMGameplayLane107();trail_peak107=0;player.gunangle=90;}
    if(mode=="trail107" && ticks>=10 && ticks<=110 && ticks mod 10==0)
        repeat(4) with(player) scrHMWeaponFire(scrHMWeaponResolve("secretweapong1"));
    if(mode=="trail107" && ticks>=10) {
        var _count=0;with(Effect) if((self[$ "name"]??"")=="venuzpistoltrail") _count++;
        trail_peak107=max(trail_peak107,_count);
        if(ticks==180) {
            scrHMGameplayCheck(trail_peak107>4&&trail_peak107<=20,"sustained Venus weapon fire keeps a bounded trail population");
            scrHMGameplayCheck(_count==0,"all real shot trails expire after firing stops");
        }
    }
    if(mode=="car107" && ticks==10) {
        scrHMGameplayLane107();
        car107=hm_props_mod_gml_VenuzCar_create(player.x,player.y,0);
        KeyCont.press_pick[player.index]=true;
        with(car107) with(id) scrHMActorCallback("on_step");
        KeyCont.press_pick[player.index]=false;
        scrHMGameplayCheck(car107.driver==player.index,"actual interaction boards golden car");
    }
    if(mode=="car107" && ticks==25) {
        with(player) scrHMGameplayCheck(scrHMPlayerNativeHidden107()&&image_alpha==0,"car driver is excluded from body, weapon and shadow renderers");
        KeyCont.press_pick[player.index]=true;
        with(car107) with(id) scrHMActorCallback("on_step");
        KeyCont.press_pick[player.index]=false;
        with(player) scrHMGameplayCheck(!scrHMPlayerNativeHidden107()&&can_walk,"bailing onto real floor restores the player renderer and movement");
    }
    if(mode=="fall107" && ticks==10) {
        scrHMGameplayLane107();
        player.fallen_x107=player.x;player.fallen_y107=player.y;
        player.fallen_area107=GameCont.area;
        GameCont.area=scrHMAreaResolve("throne");
        player.fallen_sub107=GameCont.subarea;GameCont.subarea=1;
        player.x=15000;player.y=15000;player.fallen_start107=player.y;
        player.portalfall=player.y;player.fallen_scale107=1;player.fallen_seen107=false;
        player.fallen_floor107=instance_create(player.x,player.y,Floor);
        player.fallen_floor107.x-=1000;
        player.fallen_marker107=instance_create(0,0,Nothing2Death);
        with(player.fallen_marker107) {alarm[0]=-1;image_speed=0;}
    }
    if(mode=="fall107" && ticks==35) {
        scrHMGameplayCheck(player.image_alpha==0&&player.scale<.5&&player.scale>=0,"Throne II actual falling branch shrinks and hides native body");
        scrHMGameplayCheck(player.y>player.fallen_start107+100,"Throne II falling branch retains downward motion");
        instance_destroy(player.fallen_marker107,false);
        player.fallenable=-1;
        with(player) scrHMThroneFall107(false);
        GameCont.area=player.fallen_area107;GameCont.subarea=player.fallen_sub107;
        player.x=player.fallen_x107;player.y=player.fallen_y107;player.spr_shadow_y=0;
        with(player) scrHMGameplayCheck(image_alpha==1&&scale==1,"ending the fall restores normal rendering scale");
    }
    if(mode=="waves107" && ticks==10) {
        waves_seen107=instance_number(WantPopo);vans_seen107=instance_number(WantVan);
        scrHMGameplayCheck(waves_seen107>0&&vans_seen107>0,"native generation schedules loop police and van controllers");
        scrHMGameplayCheck(!GameCont.novans,"MOD does not disable loop vans");
        with(WantVan) {canspawn=true;spawnmoment=2;}
        with(WantPopo) spawnmoment=2;
        waves_portals107=false;waves_vans107=false;waves_police107=false;
    }
    if(mode=="waves107" && ticks>10) {
        if(instance_exists(IDPDSpawn)) waves_portals107=true;
        if(instance_exists(VanSpawn)||instance_exists(Van)) waves_vans107=true;
        if(instance_exists(Grunt)||instance_exists(Inspector)||instance_exists(Shielder)||instance_exists(PopoFreak)) waves_police107=true;
        if(ticks==180) {
            scrHMGameplayCheck(waves_portals107&&waves_police107,"native wave controllers produce portals and real police");
            scrHMGameplayCheck(waves_vans107,"native loop van controller reaches spawn sequence");
        }
    }
    if(mode=="portraitprofile107" && ticks==10) {
        portrait_samples107=[];portrait_spawn107=0;
        // The actual natural scene remains present beneath the real layers.
        for(var _i=0;_i<96;++_i) with(instance_create(player.x+160+(_i mod 16)*24,player.y+(_i div 16)*24,EnemyBullet2)) {
            speed=0;alarm[0]=900;
        }
    }
    if(mode=="portraitprofile107" && ticks==45) {
        var _start=get_timer();
        hm_bosses_bossintros_mod_gml_boss_trigger("BIG DOG",scrHMModGet("mod","maincode","Bigdogportrait"),scrHMModGet("mod","maincode","Bigdogportraitfg"),mskNone,player,60);
        portrait_spawn107=get_timer()-_start;
    }
    if(mode=="portraitprofile107" && ticks==150) {
        show_debug_message("HARDMODE PORTRAIT107 "+json_stringify({spawn_us:portrait_spawn107,frames:portrait_samples107}));
        scrHMGameplayCheck(array_length(portrait_samples107)>40,"real portrait frame profile collected across entry, display and exit");
        scrHMGameplayCheck(!instance_exists(variable_instance_get(HMWorld,"hm_portrait_active")??noone),"profiled portrait finishes and releases the live scene");
    }
    if(mode=="contracts107" && ticks==10) {
        scrHMGameplayLane107();
        var _area=GameCont.area,_sub=GameCont.subarea;
        player.extra_weps=[wep_revolver,wep_shotgun];
        player.extra_weps_reload=[9,8];player.extra_weps_curse=[true,true];
        player.extra_weps_can_shoot=[false,false];
        GameCont.area=scrHMAreaResolve("venuz");GameCont.subarea=1;
        with(GameCont) scrHMAreaCall(area,"area_setup");
        scrHMGameplayCheck(player.wep==0&&player.bwep==0&&array_length(player.extra_weps)==0,"actual Venus loadout removes every old weapon slot");
        scrHMGameplayCheck(array_length(player.extra_weps_reload)==0&&array_length(player.extra_weps_can_shoot)==0,"Venus clears matching extra-slot state");
        GameCont.area=_area;GameCont.subarea=_sub;
        player.wep=wep_revolver;player.bwep=wep_shotgun;
        var _level=GameCont.level,_green=instance_create(player.x+64,player.y,FastRat);
        GameCont.level=1;with(_green) scrHMRadiationSync(true);
        scrHMGameplayCheck(_green.raddrop==0,"green rat retains MOD drop before maximum level");
        GameCont.level=PLAYER_LEVEL_MAX;repeat(5) with(_green) scrHMRadiationSync(false);
        scrHMGameplayCheck(_green.raddrop==4,"green rat equals native ordinary rat after maximum level, without repeated addition");
        _green.raddrop+=5;with(_green) scrHMRadiationSync(false);
        scrHMGameplayCheck(_green.raddrop==9,"green rat preserves absorbed radiation");
        with(Rad) instance_destroy(id,false);
        _green.hp=0;instance_destroy(_green);
        var _rads=0;with(Rad) _rads+=object_index==BigRad?10:1;
        scrHMGameplayCheck(_rads==9,"green rat actual death drops base plus absorbed radiation");
        GameCont.level=_level;
    }
    if(mode=="prompt107" && ticks==10) {
        scrHMGameplayLane107();
        hm_props_mod_gml_leave_create(player.x,player.y);
        prompt107=noone;with(CustomObject) if(name==" leave") other.prompt107=id;
        scrHMGameplayCheck(instance_exists(prompt107),"source interaction object is created");
        prompt_frames107=0;
    }
    if(mode=="prompt107" && ticks==36) player.x+=100;
    if(mode=="prompt107" && ticks==40) {
        var _n=0;with(HMBinding) if(hm_code==scrHMScriptRef(hm_props_mod_gml_E)) _n++;
        scrHMGameplayCheck(_n==0,"interaction hint expires after leaving range");
        scrHMGameplayCheck(prompt_frames107>=20,"interaction renderer was checked on physical frames");
    }
    if(mode=="retry107" && ticks==10) {
        retry_sub107=GameCont.subarea;
        retry_old107=scrWeaponPickupCreate(player.x+40,player.y,wep_revolver);
        retry_old207=scrWeaponPickupCreate(player.x+56,player.y,wep_shotgun);
        scrMakePauseButtons();retry_button107=noone;
        with(PauseButton) if(self[$ "hm_retry_level107"]??false) other.retry_button107=id;
        scrHMGameplayCheck(instance_exists(retry_button107),"Venus pause menu exposes current-stage restart");
        with(retry_button107) scrHMGameplayCheck(scrMenuButtonName()==(UberCont.opt_language=="Simplified Chinese"?"重新开始本关":"RESTART LEVEL"),"retry action has an independent translated label");
    }
    if(mode=="retry107" && ticks==15) with(retry_button107) event_user(0);
    if(mode=="retry107" && ticks==200) {
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("venuz")&&GameCont.subarea==retry_sub107,"pause action rebuilds exactly the current main or secret Venus stage");
        scrHMGameplayCheck(!instance_exists(retry_old107)&&!instance_exists(retry_old207),"real elevator cleanup removes native weapon pickups");
        var _area=GameCont.area;GameCont.area=1;scrMakePauseButtons();
        var _extra=0;with(PauseButton) if(self[$ "hm_retry_level107"]??false) _extra++;
        scrHMGameplayCheck(_extra==0,"Venus retry action is absent outside Venus");
        instance_destroy(PauseButton,false);GameCont.area=_area;
    }
    if(mode=="pellet107" && ticks==10) {
        scrHMGameplayLane107();
        pellet_target107=instance_create(player.x+40,player.y,CustomEnemy);
        with(pellet_target107) {
            sprite_index=sprBigMaggotIdle;mask_index=mskBigMaggot;hp=1000;max_hp=1000;
            on_step=undefined;on_draw=undefined;on_hurt=undefined;team=1;friction=30;
        }
        player.gunangle=0;player.accuracy=0;
        with(player) scrHMWeaponFire(scrHMWeaponResolve("secretweapong2"));
        var _n=0;with(AllyBullet) if(self[$ "hm_venus_pellet107"]??false) _n++;
        scrHMGameplayCheck(_n==6,"source Venus shotgun creates six individually tagged pellets");
    }
    if(mode=="pellet107" && ticks==15) {
        show_debug_message("HARDMODE PELLET107 "+string(pellet_target107.hp));
        scrHMGameplayCheck(pellet_target107.hp==952,"six real point-blank pellet collisions deal 48 damage despite hit invulnerability");
    }
    if(mode=="raven107" && ticks==10) {
        scrHMGameplayLane107();
        var _keeper=instance_create(14360,14280,CustomEnemy);_keeper.hp=100000;_keeper.on_step=undefined;
        for(var _i=0;_i<80;++_i) with(instance_create(14120+(_i mod 8)*24,14032+(_i div 8)*24,Corpse)) {
            sprite_index=sprBanditDead;image_speed=0;speed=0;
        }
    }
    if(mode=="raven107" && ticks==15) {
        raven_count107=instance_number(Raven)+instance_number(RavenFly);
        scrHMGameplayCheck(raven_count107>0,"source corpse branch summons live flying ravens");
    }
    if(mode=="raven107" && ticks==250) {
        show_debug_message("HARDMODE RAVEN107 "+json_stringify({initial:raven_count107,ravens:instance_number(Raven)+instance_number(RavenFly),corpses:instance_number(Corpse)}));
        scrHMGameplayCheck(instance_number(Corpse)<=80,"live Raven flight changes do not create death corpses");
        scrHMGameplayCheck(instance_number(Raven)+instance_number(RavenFly)<=80,"one-shot corpse summoning never recursively multiplies ravens");
    }
    if(mode=="junk107") {
        if(ticks==1) {junk_blast107=false;junk_native107=false;junk_portraits107={};}
        if(instance_exists(Explosion)||instance_exists(SmallExplosion)||instance_exists(GroundFlame)) junk_blast107=true;
        if(UberCont.bossintro) junk_native107=true;
        with(CustomObject) if(name=="bossintro") other.junk_portraits107[$ string(id)]=true;
        if(ticks==12 && GameCont.subarea==5) {
            var _boss=instance_find(BecomeScrapBoss,0);
            scrHMGameplayCheck(instance_exists(_boss),"3-5 generates a sleeping Big Dog");
            player.x=_boss.x+32;player.y=_boss.y;player.speed=0;
        }
        if(ticks==8) scrHMGameplayCheck(!junk_blast107,"authored scrap roof placement creates no entrance explosions");
        if(ticks==330) {
            scrHMGameplayCheck(!junk_native107,"native Big Dog portrait is suppressed in MOD junkyard");
            var _n=array_length(variable_struct_get_names(junk_portraits107));
            show_debug_message("HARDMODE DOG107 "+json_stringify({portraits:_n,native:junk_native107,bosses:instance_number(ScrapBoss),sleeping:instance_number(BecomeScrapBoss)}));
            scrHMGameplayCheck(_n==(GameCont.subarea==5?1:0),"Big Dog has exactly one MOD portrait and ordinary junkyard has none");
            scrHMGameplayLane107();
            var _decal=instance_create(14120,14120,TopDecalScrapyard);_decal.image_index=0;
            instance_destroy(_decal);
            scrHMGameplayCheck(instance_number(Explosion)>=3,"normal combat death still detonates an explosive roof prop");
            instance_destroy(Explosion,false);instance_destroy(GroundFlame,false);
            junk_quiet_roof107=instance_create(14720,14120,TopDecalScrapyard);junk_quiet_roof107.image_index=0;
            var _wall=instance_create(14720,14120,Wall),_clear=instance_create(14720,14120,PortalClear);
            with(_wall) with(_clear) event_perform_object(PortalClear,ev_collision,Wall);
        }
        if(ticks==334) {
            scrHMGameplayCheck(!instance_exists(junk_quiet_roof107)&&!instance_exists(Explosion),"real portal-cleared floor removes explosive roof without a combat detonation");
            junk_combat_roof107=instance_create(14920,14120,TopDecalScrapyard);junk_combat_roof107.image_index=0;
            var _wall=instance_create(14920,14120,Wall);scrWallDestroy(_wall);
        }
        if(ticks==338)
            scrHMGameplayCheck(!instance_exists(junk_combat_roof107)&&instance_exists(Explosion),"ordinary battle wall destruction still detonates the roof through its real floor collision");
    }
    if(mode=="police107" && ticks==10) {
        if(scrHMPoliceArea107(GameCont.area)) {
        scrHMGameplayCheck(!instance_exists(Bandit),"HQ has no native chest-camping bandits");
        var _bandits=0;with(CustomEnemy) if(scrHMScriptRef(on_step)==scrHMScriptRef(hm_enemies_mod_gml_elitebandit_step)) _bandits++;
        scrHMGameplayCheck(_bandits==0,"HQ contains no converted chest-camping bandits");
        }
        police_portal107=instance_create(player.x+120,player.y,Portal);
    }
    if(mode=="police107" && ticks==40) {
        scrHMGameplayCheck(instance_exists(police_portal107)&&police_portal107.type==2,"HQ and 6-3 retain the IDPD type after sustained MOD steps");
        scrHMGameplayCheck(police_portal107.sprite_index==sprPopoPortal,"actual exit animation uses IDPD art");
    }
    if(mode=="horror107" && ticks==10) {
        scrHMGameplayLane107();horror107=instance_create(player.x+160,player.y,HostileHorror);
        horror_x107=horror107.x;horror_y107=horror107.y;horror_moved107=false;
    }
    if(mode=="horror107" && ticks>10 && instance_exists(horror107)) {
        if(point_distance(horror_x107,horror_y107,horror107.x,horror107.y)>5) horror_moved107=true;
        scrHMGameplayCheck(!instance_exists(HorrorBullet),"palace Horror movement never restores radiation attacks");
    }
    if(mode=="horror107" && ticks==180)
        scrHMGameplayCheck(horror_moved107&&horror107.hp==16,"palace Horror actually walks and retains sixteen HP");
    if(mode=="ice107" && ticks==10) {
        scrHMGameplayLane107();ice_source107=GameCont.area;
        hm_props_mod_gml_whitecrystal_create(player.x+64,player.y);
        ice107=instance_nearest(player.x+64,player.y,CustomObject);
    }
    if(mode=="ice107" && ticks>=11 && ticks<=65 && instance_exists(ice107)) {
        with(instance_create(ice107.x,ice107.y,Flame)) {damage=0;speed=0;}
    }
    if(mode=="ice107" && ticks==70) {
        scrHMGameplayCheck(ice107.open==-10000&&instance_exists(Portal),"real fire contact fully melts the entrance crystal");
        scrHMGameplayCheck(GameCont.area==ice_source107,"opening entrance does not prematurely change current area");
        var _portal=instance_nearest(ice107.x,ice107.y,Portal);
        player.x=_portal.x;player.y=_portal.y;player.speed=0;
    }
    if(mode=="ice107" && ticks==220)
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("icecave")&&instance_number(Floor)>5,"natural portal transition reaches playable ice cave");
    if(mode=="cavewalls107" && ticks==10) {
        scrHMGameplayCheck(instance_exists(HyperCrystal),"fixture reaches actual cursed HyperCrystal boss stage");
        cavewalls107=[];
        with(Wall) if(self[$ "hm_plain106"]??false) array_push(other.cavewalls107,[id,x,y,self[$ "hm_fill_w106"]??16,self[$ "hm_fill_h106"]??16]);
        scrHMGameplayCheck(array_length(cavewalls107)>0,"cursed cave has packed deep collision before conversion");
        with(HyperCrystal) scr_hit(id,max_hp*10,HitId.Player);
    }
    if(mode=="cavewalls107" && ticks==260) {
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("caves"),"real HyperCrystal death returns cave theme");
        for(var _i=0;_i<array_length(cavewalls107);++_i) {
            var _record=cavewalls107[_i],_wall=_record[0];
            scrHMGameplayCheck(instance_exists(_wall),"theme wave preserves each packed wall identity");
            if(instance_exists(_wall)) scrHMGameplayCheck((_wall[$ "hm_fill_w106"]??16)==_record[3]&&(_wall[$ "hm_fill_h106"]??16)==_record[4],"theme wave preserves full packed collision extent");
        }
    }
    if(mode=="reflect107" && ticks==10) {
        scrHMGameplayLane107();reflect107=[];
        var _shield_types=[PopoShield,EliteShield],_shots=[PlasmaBig,PlasmaHuge,Bullet1];
        for(var _s=0;_s<2;++_s) for(var _b=0;_b<3;++_b) {
            var _xx=14144+_b*96,_yy=14064+_s*128;
            var _shield=instance_create(_xx,_yy,_shield_types[_s]);
            _shield.image_speed=0;_shield.team=3;
            var _shot=instance_create(_xx-16,_yy,_shots[_b]);
            _shot.team=team_player;_shot.creator=player;_shot.hitid=HitId.Player;_shot.direction=0;_shot.speed=2*timescale;
            array_push(reflect107,[_shot,_shield,_b]);
            with(_shot) with(_shield) event_perform_object(object_index,ev_collision,projectile);
            scrHMGameplayCheck(_shot.team==(_b==2?3:team_player),"shield reflection preserves player plasma but retains ordinary bullet behavior");
            with(_shot) scrHMGameplayCheck(!scr_can_hit(HMGameplayTest.player,false)||_b==2,"reflected plasma cannot hurt the player");
            var _target=instance_create(_xx+24,_yy,CustomEnemy);_target.hp=100;_target.team=1;
            with(_shot) scrHMGameplayCheck(scr_can_hit(_target,false),"reflected plasma can still hit enemies");
            instance_destroy(_shot,false);instance_destroy(_shield,false);instance_destroy(_target,false);
        }
    }
    if(mode=="revive107" && ticks==10) {
        scrHMGameplayLane107();
        // A live enemy keeps this a combat room, as in the native mechanic.
        revive_keeper107=instance_create(14400,14280,CustomEnemy);revive_keeper107.hp=100000;
        revive_targets107=[];
        var _types=[Grunt,Inspector,Shielder,EliteGrunt,EliteInspector,EliteShielder];
        for(var _i=0;_i<6;++_i) {
            var _e=instance_create(14128+(_i mod 3)*96,14048+(_i div 3)*128,_types[_i]);
            _e.speed=0;_e.freeze=100;_e.alarm[1]=-1;
            array_push(revive_targets107,{who:_e,type:object_get_name(_types[_i]),
                dead:_e.spr_dead,x:_e.x,y:_e.y,hp:_e.hp,body:noone,timer:noone});
            scrHMVenusShoot106(_e,10000);
        }
    }
    if(mode=="revive107" && array_contains([12,25],ticks)) {
        var _actors=[],_bodies=[],_timers=[],_effects=[],_bullets=[];
        for(var _i=0;_i<array_length(revive_targets107);++_i) {
            var _record=revive_targets107[_i],_actor=_record.who,_live=instance_exists(_actor);
            array_push(_actors,{who:_actor,type:_record.type,exists:_live,
                dead:sprite_get_name(_record.dead),origin:[_record.x,_record.y],initial_hp:_record.hp,
                actual:_live?object_get_name(_actor.object_index):"destroyed",hp:_live?_actor.hp:-1,
                position:_live?[_actor.x,_actor.y]:[],frozen:_live?(_actor[$ "frozen"]??false):false,
                portrait:_live?(_actor[$ "hm_portrait_frozen"]??false):false});
        }
        with(Corpse) array_push(_bodies,{who:id,object:object_get_name(object_index),
            sprite:sprite_get_name(sprite_index),x:x,y:y,speed:speed,index:image_index,
            no_revive:self[$ "hm_no_revive109"]??false,once:self[$ "hm_police_revive_once"]??false});
        with(WantRevivePopoFreak) {
            var _native=self[$ "hm_corpse107"]??noone,_mod=self[$ "hm_police_corpse"]??noone;
            array_push(_timers,{who:id,x:x,y:y,alarm:alarm[0],native_body:_native,mod_body:_mod,
                native_exists:instance_exists(_native),mod_exists:instance_exists(_mod),
                native_position:instance_exists(_native)?[_native.x,_native.y]:[],
                mod_position:instance_exists(_mod)?[_mod.x,_mod.y]:[]});
        }
        with(RevivePopoFreak) array_push(_effects,{who:id,x:x,y:y,alarm:alarm[0],
            native_body:self[$ "hm_corpse107"]??noone,mod_body:self[$ "hm_police_corpse"]??noone});
        with(Bullet1) array_push(_bullets,{who:id,x:x,y:y,team:team,damage:damage});
        show_debug_message("HARDMODE REVIVE107 DIAGNOSTIC "+json_stringify({tick:ticks,targets:_actors,
            bodies:_bodies,timers:_timers,effects:_effects,bullets:_bullets,
            shields:instance_number(PopoShield),elite_shields:instance_number(EliteShield),
            freaks:instance_number(PopoFreak),portals:instance_number(Portal),active:HMWorld.hm_portrait_active}));
    }
    if(mode=="revive107" && ticks==12) {
        for(var _i=0;_i<array_length(revive_targets107);++_i) {
            var _record=revive_targets107[_i],_body=noone,_matches=0,_dead=_record.dead;
            with(Corpse) if(sprite_index==_dead) {_body=id;_matches++;}
            scrHMGameplayCheck(!instance_exists(_record.who) && _matches==1,
                "each of the six real police targets dies and creates exactly its native corpse");
            _record.body=_body;
            scrHMGameplayReviveBinding107(_record,true);
        }
    }
    if(mode=="revive107" && ticks==25)
        scrHMGameplayCheck(instance_number(WantRevivePopoFreak)==(GameCont.loops>=3?6:0),"real deaths schedule one original revival timer per police only from loop three");
    if(mode=="revive107" && array_contains([25,40,100,400,790],ticks)) {
        for(var _i=0;_i<array_length(revive_targets107);++_i)
            scrHMGameplayReviveBinding107(revive_targets107[_i]);
        scrHMGameplayCheck(instance_number(WantRevivePopoFreak)==(GameCont.loops>=3?6:0),
            "the entire moving six-corpse cohort keeps its original exact timer total");
        if(ticks==790) scrHMGameplayCheck(instance_number(PopoFreak)==0 && instance_number(RevivePopoFreak)==0,
            "the full native 800-tick wait is preserved before either resurrection stage");
    }
    if(mode=="revive107" && ticks==30) {
        var _old=revive_targets107[0].body;
        revive_decoy107=instance_create(_old.x,_old.y,Corpse);
        revive_decoy107.sprite_index=mskNone;revive_decoy107.mask_index=mskNone;
        for(var _i=0;_i<array_length(revive_targets107);++_i) {
            var _body=revive_targets107[_i].body;
            _body.x=14120+(_i mod 3)*96;_body.y=14140+(_i div 3)*96;_body.speed=0;
        }
    }
    if(mode=="revive107" && array_contains([30,790,815,835,855],ticks)) {
        var _corpses=[];with(Corpse) array_push(_corpses,[x,y,sprite_index]);
        show_debug_message("HARDMODE REVIVE107 "+json_stringify({tick:ticks,timers:instance_number(WantRevivePopoFreak),effects:instance_number(RevivePopoFreak),freaks:instance_number(PopoFreak),portal:instance_number(Portal),corpses:_corpses}));
    }
    if(mode=="revive107" && ticks==860) {
        scrHMGameplayCheck(instance_number(PopoFreak)==(GameCont.loops>=3?6:0),"native 800-tick timers actually revive police corpses as IDPD Freaks");
        for(var _i=0;_i<array_length(revive_targets107);++_i) {
            var _body=revive_targets107[_i].body;
            scrHMGameplayCheck(instance_exists(_body) && instance_is(_body,GameCont.loops>=3?PopoFreak:Corpse),
                "all six exact original corpse IDs complete the real native resurrection only from Loop3");
        }
        scrHMGameplayCheck(instance_exists(revive_decoy107) && instance_is(revive_decoy107,Corpse),
            "the invisible logic corpse never steals a police resurrection");
    }
    if(mode=="revive107" && ticks==870 && GameCont.loops>=3) {
        var _freak=revive_targets107[0].body;
        revive_freak_dead107=_freak.spr_dead;
        _freak.speed=0;_freak.freeze=100;
        scrHMVenusShoot106(_freak,10000);
    }
    if(mode=="revive107" && ticks==875 && GameCont.loops>=3) {
        var _body=noone,_matches=0,_dead=revive_freak_dead107;
        with(Corpse) if(sprite_index==_dead) {_body=id;_matches++;}
        scrHMGameplayCheck(_matches==1 && instance_number(WantRevivePopoFreak)==1,
            "a genuinely revived Freak death creates exactly one new native corpse and timer");
        revive_freak_record107={body:_body,timer:noone};
        scrHMGameplayReviveBinding107(revive_freak_record107,true);
        if(instance_exists(revive_freak_record107.timer))
            scrHMGameplayCheck(revive_freak_record107.timer.alarm[0]>780,
                "the Freak's next life retains the original 800-tick timer interval");
    }
    if(mode=="revive107" && array_contains([890,1000,1400,1660],ticks) && GameCont.loops>=3) {
        scrHMGameplayReviveBinding107(revive_freak_record107);
        scrHMGameplayCheck(instance_number(WantRevivePopoFreak)==1 && instance_number(PopoFreak)==5,
            "the returned Freak's second death keeps a single full-interval revival while its five peers remain alive");
        if(ticks==1660) scrHMGameplayCheck(instance_number(RevivePopoFreak)==0,
            "the returned Freak cannot skip its next complete native waiting interval");
    }
    if(mode=="revive107" && ticks==900 && GameCont.loops>=3) {
        var _body=revive_freak_record107.body;
        _body.x=14320;_body.y=14200;_body.speed=0;
    }
    if(mode=="revive107" && ticks==1700 && GameCont.loops>=3) {
        var _body=revive_freak_record107.body;
        scrHMGameplayCheck(instance_exists(_body) && instance_is(_body,PopoFreak)
            && instance_number(PopoFreak)==6 && instance_number(WantRevivePopoFreak)==0
            && instance_number(RevivePopoFreak)==0,
            "the returned Freak's exact new corpse completes a second real 800-tick plus effect resurrection");
    }
    if(mode=="van107" && ticks==10) {
        scrHMGameplayLane107();van107=instance_create(player.x+160,player.y,Van);
        for(var _i=0;_i<28;++_i) for(var _j=0;_j<5;++_j) instance_create(13300+_i*32,14100+_j*32,Floor);
        van_exploded107=false;van_custom107=noone;van_converted107=false;van_freak_peak107=0;
        van_hp107=van107.hp;
        scrHMGameplayCheck(van107.freak==(GameCont.loops>=3),"native van danger threshold follows actual loop count");
    }
    if(mode=="van107" && ticks>10 && !van_converted107) {
        with(CustomObject) if(name=="3dvan") {other.van_custom107=id;break;}
        if(instance_exists(van_custom107)) {
            van_converted107=true;
            scrHMGameplayCheck(van_custom107.hm_freak107==(GameCont.loops>=3),"converted Hardmode van retains loop danger policy");
        }
    }
    if(mode=="van107" && ticks>10 && van_converted107 && !instance_exists(van_custom107)) van_exploded107=true;
    if(mode=="van107" && ticks>10) van_freak_peak107=max(van_freak_peak107,instance_number(PopoFreak));
    if(mode=="van107" && ticks>10 && instance_exists(van107) && van107.hp!=van_hp107) {
        show_debug_message("HARDMODE VAN107 DAMAGE "+json_stringify({tick:ticks,hp:van107.hp,x:van107.x,y:van107.y}));van_hp107=van107.hp;
    }
    if(mode=="van107" && ticks>10 && instance_exists(van107) && ticks mod 10==0)
        show_debug_message("HARDMODE VAN107 "+json_stringify({tick:ticks,x:van107.x,y:van107.y,drive:van107.drive,speed:van107.drivespeed,hp:van107.hp,freak:van107.freak}));
    if(mode=="van107" && ticks==150) {
        scrHMGameplayCheck(van_converted107,"real native van is converted to the Hardmode vehicle");
        scrHMGameplayCheck(van_exploded107==(GameCont.loops>=3),"loop-three Hardmode van detonates after stopping, earlier vans unload normally");
        if(GameCont.loops<3) scrHMGameplayCheck(instance_exists(van_custom107)&&van_custom107.land==0,"ordinary Hardmode van completes its unload and remains parked");
        else scrHMGameplayCheck(van_freak_peak107>=3,"stopped dangerous van releases native IDPD Freaks");
    }
}

function scrHMGameplayRender107() {
    if(mode=="fall107" && ticks>=12 && ticks<=30) {
        var _n=0;with(HMBinding) if(hm_code==scrHMScriptRef(hm_maincode_mod_gml_PortalShrink)) _n++;
        scrHMGameplayCheck(_n==1,"Throne II falling uses one persistent portal renderer on every physical frame");
    }
    if(mode=="portraitprofile107" && ticks>15 && ticks<145)
        array_push(portrait_samples107,[ticks,get_timer()-hm_frame_start106,instance_exists(variable_instance_get(HMWorld,"hm_portrait_active")??noone)]);
    if(mode=="prompt107" && ticks>=12 && ticks<=34) {
        var _n=0;with(HMBinding) if(hm_code==scrHMScriptRef(hm_props_mod_gml_E)&&creator==other.prompt107) _n++;
        scrHMGameplayCheck(_n==1,"interaction text has exactly one renderer on every physical frame");
        prompt_frames107++;
    }
    if((mode=="prompt107"&&array_contains([15,16,40],ticks))
        ||(mode=="retry107"&&ticks==12)||(mode=="police107"&&ticks==40)
        ||(mode=="cavewalls107"&&array_contains([12,260],ticks))
        ||(mode=="car107"&&array_contains([15,28],ticks))
        ||(mode=="fall107"&&ticks==22))
        if(surface_exists(application_surface)) surface_save(application_surface,game_directory+mode+"-"+string(ticks)+"-"+string(age)+".png");
}

// Real native callbacks and collision paths, isolated from user saves.
function scrHMGameplayRepairs108() {
    if(mode=="wall108" && ticks==12) {
        var _plain=0,_detail=0,_fringe=0;
        with(Wall) {if(scrHMPlainWall106()) _plain++;else _detail++;}
        with(TopSmall) if(position_meeting(x+8,y+8,Wall)) _fringe++;
        scrHMGameplayCheck(_plain>0&&_detail>0,"normal generation retains compact solid fill and detailed boundary");
        scrHMGameplayCheck(_fringe>0,"transition sprites survive over exterior collision cells");
        var _n=instance_number(TopSmall);scrHMWallTransitions108();
        scrHMGameplayCheck(instance_number(TopSmall)==_n,"repeat terrain maintenance does not accumulate fringe sprites");
        wall_frame108=true;
    }
    if(mode=="venuswall108" && ticks==20) {
        var _fill=0;with(Wall) if(self[$ "hm_interior_wall"]??false) _fill++;
        scrHMGameplayCheck(_fill==0,"authored Venus map has no synthetic exterior wall ring");
        // Secret room 400 has 28 authored floor cells. Require real geometry
        // without treating a legitimately compact room as a missing map.
        scrHMGameplayCheck(instance_number(Floor)>5&&instance_number(Wall)>10,"mansion retains authored floor and visible walls");
        // Native wall frames deliberately wrap: choose(0..4)+choose(0,4)
        // may equal the frame count. A sprite asset assigned as the index
        // is the actual source typo; ordinary wrapped indices are valid.
        var _bad=0;with(Wall) if(!sprite_exists(outspr)||!sprite_exists(topspr)||outindex==sprWall103Out) _bad++;
        scrHMGameplayCheck(_bad==0,"mansion walls retain valid art and no sprite-ID-as-frame assignments");
    }
    if(mode=="pickup108" && ticks==10) {
        scrHMGameplayLane107();GameCont.area=scrHMAreaResolve("venuz");
        pickups108=[];
        for(var _i=0;_i<8;++_i) {
            var _p=scrWeaponPickupCreate(14012,14032+_i*32,wep_shotgun);
            _p.direction=180;_p.speed=16*timescale;_p.friction=0;
            with(_p) scrHMVenusPickup108();array_push(pickups108,_p);
            instance_create(13984,14016+_i*32,InvisiWall);
        }
    }
    if(mode=="pickup108" && ticks==45) {
        for(var _i=0;_i<array_length(pickups108);++_i) with(pickups108[_i]) {
            scrHMGameplayCheck(position_meeting(x,y,Floor)&&!place_meeting(x,y,InvisiWall),"fast chest-like weapon ejection stays on reachable current floor");
            scrHMGameplayCheck(wep==wep_shotgun,"boundary recovery preserves the actual dropped weapon");
        }
    }
    if(mode=="car108" && ticks==10) {
        scrHMGameplayLane107();
        var _car=hm_props_mod_gml_VenuzCar_create(player.x,player.y,0);
        KeyCont.press_pick[player.index]=true;
        with(_car) with(id) scrHMActorCallback("on_step");
        KeyCont.press_pick[player.index]=false;
        scrHMGameplayCheck(_car.driver==player.index,"normal interaction boards the real golden car");
        var _touch=KeyCont.touch[player.index],_pad=UberCont.opt_gamepad;
        for(var _device=0;_device<2;++_device) for(var _angle=0;_angle<360;_angle+=90) {
            KeyCont.touch[player.index]=(_device==0);UberCont.opt_gamepad=(_device==1);
            KeyCont.moving[player.index]=true;KeyCont.dir_move[player.index]=_angle;
            // Run the source callback with the actual input adapter, then
            // integrate its velocity at the host's 30/60 physical step size.
            var _x0=player.x,_y0=player.y;
            _car.x=_x0;_car.y=_y0;_car.speed=0;_car.image_angle=_angle;_car.z=0;_car.portal=200;
            for(var _j=0;_j<15;++_j) {
                with(_car) with(id) scrHMActorCallback("on_step");
                _car.x+=_car.hspeed/timescale;_car.y+=_car.vspeed/timescale;
            }
            var _travel=point_distance(_x0,_y0,_car.x,_car.y);
            scrHMGameplayCheck(_travel>12,"both touch and gamepad directions accelerate the driven car");
            scrHMGameplayCheck(abs(angle_difference(point_direction(_x0,_y0,_car.x,_car.y),_angle))<.01,"car drives straight toward each of four analog directions");
            scrHMGameplayCheck(abs(angle_difference(_car.image_angle,_angle))<.01,"held direction does not cause continuous spinning");
        }
        KeyCont.touch[player.index]=_touch;UberCont.opt_gamepad=_pad;KeyCont.moving[player.index]=false;
        instance_destroy(_car,false);
    }
    if(mode=="portal108" && ticks==10) {
        scrHMGameplayLane107();
        scrHMModSet("mod","options","portals","1");
        portal108=instance_create(player.x+20,player.y,Portal);
        with(portal108) {sprite_index=sprPortal;endgame=100;close=false;image_speed=0;}
        portal_enter108=false;
    }
    if(mode=="portal108" && ticks==12) {
        scrHMGameplayCheck(portal108.close&&portal108.endgame<=30&&portal108.alarm[1]>0,"source shrink radius commits real native portal entry and its transition alarm");
        scrHMGameplayCheck(player.mask_index==mskNone,"committed entry releases the player's wall mask");
        instance_destroy(portal108,false);
    }
    if(mode=="police108" && ticks==10) {
        scrHMGameplayLane107();
        var _saved=GameCont.loops;GameCont.loops=3;var _freak=0,_regular=0,_elite=0;
        for(var _i=0;_i<180;++_i) {
            // Exercise the real portal event, not a separate spawn model.
            var _p=instance_create(14360,14160,IDPDSpawn);
            with(_p) {alarm[1]=-1;event_perform(ev_alarm,1);}
            with(enemy) {
                if(object_index==PopoFreak) _freak++;
                else if(array_contains([EliteGrunt,EliteInspector,EliteShielder],object_index)) _elite++;
                else _regular++;
                instance_destroy(id,false);
            }
            instance_destroy(_p,false);
        }
        scrHMGameplayCheck(_freak>60&&_freak<120&&_regular>10&&_elite>10,"late-loop real portals produce both halves of the mixed police roster");
        GameCont.loops=_saved;
        var _van=instance_create(14200,14160,CustomObject);_van.hm_freak107=true;_van.land=1;_van.drivespeed=0;_van.speed=0;
        GameCont.loops=3;with(_van) scrHMVanStop107();
        scrHMGameplayCheck(!instance_exists(_van)&&instance_number(enemy)==3,"stopped dangerous van releases exactly three members of the mixed roster");
        GameCont.loops=_saved;
    }
    if(mode=="tank108" && ticks==10) {
        scrHMGameplayLane107();
        var _old=GameCont.loops;GameCont.loops=3;
        var _tank=hm_enemies_mod_gml_IDPDTank_create(player.x+96,player.y,0);
        with(_tank) {scrHMRadiationSync(true);scrHMTankRadiation108();}
        scrHMGameplayCheck(_tank.raddrop==66,"loop-three tank has 70 base radiation with pre-cap MOD reduction");
        _tank.raddrop+=5;repeat(4) with(_tank) {scrHMTankRadiation108();scrHMRadiationSync(true);}
        scrHMGameplayCheck(_tank.raddrop==71,"tank retains absorbed radiation without repeated base addition");
        with(_tank) scrHMRadiationSync(false);
        scrHMGameplayCheck(_tank.raddrop==75,"max-level tank restores 70 original base plus absorbed radiation");
        scrHMGameplayCheck(_tank.spawnanimation==0&&_tank.spr_idle==scrHMModGet("mod","enemies","IDPDTankidle"),"tank is active without old entrance presentation");
        hm_bosses_bossintros_mod_gml_boss_trigger("IDPD TANK",mskNone,mskNone,mskNone,_tank,60);
        scrHMGameplayCheck(!instance_exists(HMWorld.hm_portrait_active),"tank never starts a portrait/camera presentation");
        var _shot=instance_create(player.x+96,player.y,CustomProjectile);
        _shot.creator=_tank;_shot.charge=.5;_shot.aim=0;_tank.gunangle=90;
        with(_shot) scrHMTankAim108();
        scrHMGameplayCheck(abs(_shot.aim)<=1.5&&abs(_shot.aim)>0,"tank early charge has limited angular tracking");
        _shot.charge=1.1;var _aim=_shot.aim;_tank.gunangle=180;
        with(_shot) scrHMTankAim108();
        scrHMGameplayCheck(_shot.aim==_aim,"late charge warning is locked to the eventual laser direction");
        instance_destroy(_shot,false);
        scrHMModSet("mod","options","bossoutros","1");
        _tank.hp=0;instance_destroy(_tank);
        scrHMGameplayCheck(!instance_exists(HMWorld.hm_portrait_active),"actual tank death callback skips its departure camera presentation");
        hm_bosses_bossintros_mod_gml_boss_trigger("BIG DOG",mskNone,mskNone,mskNone,player,60);
        scrHMGameplayCheck(!instance_exists(HMWorld.hm_portrait_active),"loop boss portrait is disabled");
        var _intro_option=UberCont.opt_bossintro,_paused=UberCont.paused;
        UberCont.opt_bossintro=true;UberCont.bossintro=false;
        for(var _loop=1;_loop<=3;_loop+=2) {
            GameCont.loops=_loop;scrBossIntro(3);
            scrHMGameplayCheck(!UberCont.bossintro&&UberCont.paused==_paused,
                "native throne portrait entry also stays disabled after looping");
        }
        UberCont.opt_bossintro=_intro_option;
        GameCont.loops=_old;
    }
    if(mode=="tankportal108" && ticks==10) {
        scrHMGameplayLane107();var _clears=instance_number(PortalClear);
        tankportal108=scrHMTankPortal108(player.x+128,player.y,180);
        scrHMGameplayCheck(tankportal108.x==player.x+128&&tankportal108.y==player.y,
            "tank portal Create preserves its requested position without random relocation");
        scrHMGameplayCheck(instance_number(PortalClear)==_clears,
            "tank portal does not clear an unrelated tile during van-style placement");
        vanportal108=instance_create(player.x-64,player.y,VanSpawn);
        scrHMGameplayCheck(tankportal108.sprite_index==sprVanPortalStart,"tank uses the same large IDPD opening as a van");
        scrHMGameplayCheck(sprite_get_width(sprHMVanWarning108)==24&&sprite_get_width(sprHMIDPDTankWarning108)==24&&sprite_get_height(sprHMIDPDTankWarning108)==24,"warning assets use supplied van and exact replacement tank icon");
        warning_frames108=0;tank_opened108=false;
    }
    if(mode=="tankportal108" && ticks==85) {
        var _n=0;with(CustomEnemy) if(name=="IDPDTank") _n++;
        scrHMGameplayCheck(_n>=1,"large portal's real alarms spawn the IDPD tank");
        scrHMGameplayCheck(warning_frames108>=20,"warning is rendered throughout the portal opening");
        scrHMGameplayCheck(!instance_exists(HMWorld.hm_portrait_active),"portal arrival never freezes the scene for a tank presentation");
    }
    if(mode=="tankportal108" && ticks>=10) {
        // The isolated lane is far from the generated map. Aim the actual
        // camera at both portals before rendering, without mouse offsets.
        global.hm_camera_targets[global.index]=noone;
        view_xview=player.x+32-view_width/2;view_yview=player.y-24-view_height/2;
        BackCont.viewxf=view_xview;BackCont.viewyf=view_yview;
        BackCont.viewx2=0;BackCont.viewy2=0;BackCont.force_snap_camera_position=true;
        KeyCont.dis_fire[player.index]=0;
        camera_set_view_pos(view_camera,view_xview,view_yview);
    }
    if(mode=="sniper108" && ticks==10) {
        scrHMGameplayLane107();
        var _mount=instance_create(player.x+96,player.y,Wolf);
        sniper108=instance_create(_mount.x,_mount.y-12,Sniper);sniper108.mount=_mount;sniper108.mask_index=mskNone;
        sniper108.nexthurt=0;sniper108.hp=100;sniper108.freeze=50;
        instance_destroy(_mount,false);
    }
    if(mode=="sniper108" && ticks==12) {
        scrHMGameplayCheck(sniper108.mount>0&&sniper108.mask_index==mskBandit,"falling rider has its hit mask before ten-tick landing");
        var _hp=sniper108.hp;var _shot=instance_create(sniper108.x,sniper108.y,Bullet1);
        _shot.team=team_player;_shot.damage=3;_shot.hitid=HitId.Player;
        with(sniper108) with(_shot) event_perform(ev_collision,hitme);
        scrHMGameplayCheck(sniper108.hp<_hp,"real player projectile damages the dismounted sniper during its fall");
    }
    if(mode=="reflect108" && ticks==10) {
        scrHMGameplayLane107();
        var _callbacks=[hm_enemies_mod_gml_bigshield_step,hm_enemies_mod_gml_EliteSpiderShield_step,hm_enemies_mod_gml_customshield_step];
        for(var _c=0;_c<3;++_c) for(var _b=0;_b<2;++_b) {
            var _shield=instance_create(player.x+96,player.y,CustomObject);
            _shield.sprite_index=sprShieldB;_shield.mask_index=mskShield;_shield.team=3;_shield.image_speed=0;
            _shield.creator=player;_shield.time=100;_shield.on_step=undefined;
            var _shot=instance_create(_shield.x+4,_shield.y,_b==0?PlasmaBig:PlasmaHuge);
            _shot.team=team_player;_shot.hitid=HitId.Player;_shot.direction=180;_shot.speed=0;
            with(_shield) with(id) scrHMInvokeHere(_callbacks[_c],[]);
            scrHMGameplayCheck(_shot.team==team_player&&_shot.hitid==HitId.Player,"custom crystal/spider shield keeps plasma damage attribution");
            instance_destroy(_shot);
            var _children=0;with(projectile) if(instance_is(id,PlasmaBig)||instance_is(id,PlasmaBall)) {
                _children++;
                scrHMGameplayCheck(team==team_player&&!scr_can_hit(HMGameplayTest.player,false),"reflected plasma's real explosion descendants cannot hit the player");
            }
            scrHMGameplayCheck(_children==(_b==0?10:4),"reflected plasma keeps its full native split/explosion payload");
            with(projectile) instance_destroy(id,false);instance_destroy(_shield,false);
        }
    }
    if(mode=="beam108" && ticks==10) {
        scrHMGameplayLane107();
        var _beam=instance_create(15008,15008,NothingBeam);_beam.alarm[0]=-1;_beam.alarm[1]=-1;
        var _wall=scrHMFillBlock106(14992,15120,64,64);var _old_us=0,_new_us=0;
        for(var _i=0;_i<30;++_i) with(_beam) {
            x=15008+(_i mod 3)*2;y=15008;_wall.y=15016+_i*16;
            var _time=get_timer();image_yscale=1;
            repeat(1024) {image_yscale-=timescale;if(place_meeting(x,y,Wall)) break;}
            var _expected=image_yscale;_old_us+=get_timer()-_time;
            _time=get_timer();scrHMThroneBeam108();_new_us+=get_timer()-_time;
            scrHMGameplayCheck(image_yscale==_expected,"optimized throne ray preserves the exact original collision scale");
        }
        show_debug_message("HARDMODE BEAM108 "+json_stringify({legacy_us:_old_us,optimized_us:_new_us,rate:rate}));
        instance_destroy(_beam,false);instance_destroy(_wall,false);
    }
    if(mode=="filter108" && ticks==10) {
        scrHMGameplayLane107();
        for(var _i=0;_i<512;++_i) with(instance_create(player.x+80,player.y,EnemyBullet2)) {
            team=_i mod 3;if(_i mod 2==0) hm_optional108=_i mod 5;
            speed=0;alarm[0]=1000;
        }
        var _fields=["team","hm_optional108","object_index","alarm0"],_values=[[1,2],[undefined,3],[EnemyBullet2],[1000]];
        var _a=0,_b=0;
        for(var _f=0;_f<4;++_f) for(var _op=0;_op<6;++_op) {
            var _t=get_timer(),_expected=scrHMFilter([projectile],_fields[_f],_values[_f],_op);_a+=get_timer()-_t;
            _t=get_timer();var _actual=scrHMFilter(projectile,_fields[_f],_values[_f],_op);_b+=get_timer()-_t;
            scrHMGameplayCheck(array_length(_expected)==array_length(_actual),"native filter preserves counts including optional fields, alarms and comparisons");
            for(var _j=0;_j<array_length(_expected);++_j)
                scrHMGameplayCheck(_expected[_j]==_actual[_j],"native filter preserves instance selection and ordering");
        }
        show_debug_message("HARDMODE FILTER108 "+json_stringify({legacy_us:_a,optimized_us:_b,rate:rate}));
        scrHMGameplayCheck(array_length(scrHMFilter(undefined,"team",[1],0))==0,"undefined filter targets retain empty-instance semantics");
        scrHMGameplayCheck(array_length(scrHMFilter({},"team",[1],0))==0,"struct filter targets retain empty-instance semantics");
    }
    if(mode=="crater108" && ticks==10) {
        scrHMGameplayLane107();
        var _van=instance_create(player.x+120,player.y,CustomObject);
        _van.baby=noone;
        with(_van) with(id) hm_enemies_mod_gml_vanexplo();
        var _n=0;with(Effect) if(self[$ "hm_van_crater108"]??false) {
            _n++;scrHMGameplayCheck(image_xscale==1&&image_yscale==1,"police van explosion leaves small scorch sprites");
        }
        scrHMGameplayCheck(_n==3,"police van leaves three separate small craters");
        instance_destroy(_van,false);
    }
    if(mode=="text108" && ticks==10) {
        scrLanguageSet("Simplified Chinese");UberCont.opt_language="Simplified Chinese";
        var _names=["VENUZ PISTOL","VENUZ SHOTGUN","VENUZ MINIGUN","VENUZ ROCKET LAUNCHER","VENUZ SMG"];
        for(var _i=0;_i<array_length(_names);++_i) {
            var _text=scrHMLocalize(_names[_i]);
            scrHMGameplayCheck(string_pos("金星",_text)==1&&string_pos("维纳斯",_text)==0,"all exported Venus weapon display names use 金星");
        }
    }
}

function scrHMGameplayRender108() {
    if(mode=="tankportal108" && ticks>=12&&ticks<=40) {
        if(instance_exists(tankportal108)&&tankportal108.sprite_index==sprVanPortalStart) warning_frames108++;
    }
    if(array_contains(["wall108","venuswall108","pickup108","tankportal108"],mode)
        && array_contains([20,40,84],ticks) && surface_exists(application_surface))
        surface_save(application_surface,game_directory+mode+"-"+string(ticks)+"-"+string(age)+".png");
}

// Exercise real host events and source callbacks, in isolated test saves.
function scrHMGameplayRepairs109() {
    scrHMGameplayRequests109();
    if(mode=="contracts109" && ticks==10) {
        scrHMGameplayLane107();
        var _selector=instance_create(0,0,CustomModeWeaponSelector);
        instance_deactivate_object(GameCont);
        for(var _w=1;_w<=maxwep;++_w) {scr_weapon_get_area(_w);scr_weapon_get_name(_w);}
        with(_selector) event_user(1);
        scrHMGameplayCheck(array_length(_selector.groups)==_selector.group_count,"real custom selector builds/sorts all weapon metadata without GameCont");
        instance_activate_object(GameCont);instance_destroy(_selector,false);
        var _body=noone,_portal=noone;
        with(player) _body=scrHMBindDraw(hm_maincode_mod_gml_PortalShrink,-10);
        with(instance_create(player.x,player.y,Portal)) {
            _portal=scrHMBindDraw(hm_maincode_mod_gml_StablePortal,-10);instance_destroy(id,false);
        }
        scrHMGameplayCheck(_body.depth<_portal.depth,"entry body draws strictly above stable portal independent of creation order");
        var _tech=instance_create(player.x+48,player.y,TechnoMancer);
        with(_tech) {hp=0;instance_destroy();}
        var _corpse=noone;with(CorpseActive) if(sprite_index==sprTechnoMancerDead) _corpse=id;
        scrHMGameplayCheck(instance_exists(_corpse)&&_corpse.hm_no_revive109,"TechnoMancer death marks its actual moving corpse");
        with(_corpse) {var _spr=sprite_index;instance_change(Corpse,false);sprite_index=_spr;}
        var _freaks=instance_number(Freak),_circle=instance_create(_corpse.x,_corpse.y,ReviveCircle);
        with(_circle) event_perform(ev_alarm,0);
        show_debug_message("HARDMODE REVIVE109 "+json_stringify({exists:instance_exists(_corpse),type:_corpse.object_index,flag:_corpse.hm_no_revive109,spr:_corpse.sprite_index,before:_freaks,after:instance_number(Freak)}));
        scrHMGameplayCheck(instance_exists(_corpse)&&_corpse.object_index==Corpse&&instance_number(Freak)==_freaks,"necromancer circle cannot revive TechnoMancer into Freak");
        var _ordinary=instance_create(player.x+64,player.y,Corpse);_ordinary.sprite_index=sprBanditDead;
        scrHMGameplayCheck(scrHMReviveNearest109(_corpse.x,_corpse.y)==_ordinary,"necromancer skips nearby ineligible boss in target selection");
        _circle=instance_create(_ordinary.x,_ordinary.y,ReviveCircle);with(_circle) event_perform(ev_alarm,0);
        scrHMGameplayCheck(instance_number(Freak)==_freaks+1,"ordinary corpses still revive");
        instance_destroy(enemy,false);instance_destroy(Corpse,false);
    }
    if(mode=="drops109" && ticks==10) {
        scrHMGameplayLane107();GameCont.loops=3;
        var _tank=hm_enemies_mod_gml_IDPDTank_create(player.x+80,player.y,0);
        var _n=instance_number(AmmoPickup)+instance_number(HPPickup);
        with(_tank) {scrHMTankSupplies109();scrHMTankSupplies109();}
        scrHMGameplayCheck(instance_number(AmmoPickup)+instance_number(HPPickup)==_n+2,"loop-three tank supplies are two drops exactly once");
        with(_tank) {scrHMRadiationSync(true);scrHMTankRadiation108();scrHMRadiationSync(false);}
        scrHMGameplayCheck(_tank.raddrop==70,"tank supply change retains 70 post-cap base radiation");
        instance_destroy(_tank,false);GameCont.area=scrHMAreaResolve("oasis");
        var _fish=instance_create(player.x+48,player.y,BoneFish);
        with(_fish) scrHMRadiationSync(true);
        scrHMGameplayCheck(_fish.raddrop==0,"bone fish retains original reduced pre-cap radiation");
        with(_fish) {scrHMRadiationSync(false);raddrop+=7;repeat(8)scrHMRadiationSync(false);}
        scrHMGameplayCheck(_fish.raddrop==17,"post-cap bone fish drops 10 base and preserves absorbed radiation idempotently");
        instance_destroy(_fish,false);
    }
    if(mode=="altar109" && ticks==15) {
        scrHMGameplayCheck(instance_number(ProtoStatue)==1,"natural palace 7-4 generation supplies one crown entrance");
        instance_destroy(ProtoStatue,false);GameCont.crownvisits=3;scrHMCrownAltar109();
        scrHMGameplayCheck(!instance_exists(ProtoStatue),"original three-visit cap forbids new crown altar");
        GameCont.crownvisits=2;repeat(4)scrHMCrownAltar109();
        scrHMGameplayCheck(instance_number(ProtoStatue)==1,"remaining visit permits exactly one altar");
    }
    if(mode=="hunter109" && ticks==10) {
        with(enemy) hp=0;
        scrHMGameplayCheck(scrHMPendingBoss(),"delayed hunter controller is pending combat immediately after generation");
    }
    if(mode=="hunter109" && ticks==300)
        scrHMGameplayCheck(scrHMPendingBoss()&&!instance_exists(Portal),"cleared 5-5 cannot exit during original hunter arrival wait");
    // At loop zero the native WantLH delay is 210, following the authored
    // 500-tick arrival wait. Inspect after both have completed.
    if(mode=="hunter109" && ticks==730) {
        show_debug_message("HARDMODE HUNTER109 "+json_stringify({normal:instance_number(LilHunter),flying:instance_number(LilHunterFly),pending:instance_number(WantLH)}));
        scrHMGameplayCheck(instance_number(LilHunter)+instance_number(LilHunterFly)==1+floor(GameCont.loops/2),"real delayed WantLH adds one hunter every two loops");
        scrHMGameplayCheck(!instance_exists(Portal),"no portal opens before the arriving hunters");
    }
    if(mode=="gators109" && ticks==15) {
        var _n=0;with(CustomEnemy) if(name=="gatorboss") _n++;
        scrHMGameplayCheck(_n==1+floor(GameCont.loops/2),"natural sewer encounter adds one super gator every two loops");
    }
    if(mode=="birds109" && ticks==10) with(enemy) hp=0;
    if(mode=="birds109" && ticks==400) {
        var _n=0,_r=instance_number(RavenFly)+instance_number(Raven);
        with(CustomEnemy) if(name=="BIG BIRD") {_n++;target=other.player;hm_bosses_ravenboss_mod_gml_ravenboss_callbackup(1);}
        scrHMGameplayCheck(_n==1+floor(GameCont.loops/2),"real threshold spawner adds one big bird every two loops");
        scrHMGameplayCheck(instance_number(RavenFly)+instance_number(Raven)-_r==GameCont.loops+1,"all birds combined request only the original single-boss minion budget");
    }
    if(mode=="water109" && ticks==15) {
        scrHMGameplayLane107();
        var _water=instance_create(16001,16003,Floor);_water.traction=2;
        var _dry=instance_create(16033,16003,Floor);_dry.traction=0;
        HMWorld.hm_water_map=undefined;
        scrHMGameplayCheck(!scrHMWaterAt(16000.99,16019)&&scrHMWaterAt(16001.01,16019),"fractional left water edge excludes neighbouring dry space");
        scrHMGameplayCheck(scrHMWaterAt(16032.99,16019)&&!scrHMWaterAt(16033,16019),"bank begins at exact half-open water boundary");
        scrHMGameplayCheck(!scrHMWaterAt(16017,16002.99)&&scrHMWaterAt(16017,16003.01),"fractional upper water edge is exact");
        _water.traction=0;
        scrHMGameplayCheck(!scrHMWaterAt(16017,16019),"same-count floor traction change immediately removes swimming");
        _water.traction=2;
        var _patch=instance_create(16017,16019,FloorExplo);HMWorld.hm_water_map=undefined;
        scrHMGameplayCheck(!scrHMWaterAt(16020,16022),"new dry explosion patch overrides remaining water rectangle");
        instance_destroy(_patch,false);
    }
    if(mode=="crystals109" && ticks==15) {
        scrHMGameplayLane107();var _n=0;
        repeat(400) {var _crystal=scrHMLoopCrystal109(player.x+64,player.y);if(instance_exists(_crystal)) {_n++;instance_destroy(_crystal,false);}}
        scrHMGameplayCheck(_n>0&&_n<40,"loop population adds pictured big crystal with bounded original-style weight");
        GameCont.loops=0;var _added=0;repeat(200) if(instance_exists(scrHMLoopCrystal109(player.x+64,player.y))) _added++;
        scrHMGameplayCheck(_added==0,"new big crystal distribution is loop-only");
    }
    if(mode=="night109" && ticks==10) {
        // Keep all naturally created types and run their actual damage/wake
        // paths. Never blanket-delete invisible enemies or wall inhabitants.
        show_debug_message("HARDMODE NIGHT109 INITIAL "+string(instance_number(enemy)));
        var _ones=[];with(hitme) if(hp==1&&max_hp==1) array_push(_ones,{type:object_get_name(object_index),spr:sprite_index,alpha:image_alpha,name:self[$ "name"],step:self[$ "on_step"],draw:self[$ "on_draw"],mask:mask_index});
        show_debug_message("HARDMODE NIGHT109 ONE_HP "+json_stringify(_ones));
        var _blank=0;with(CustomEnemy) if(name==""&&!sprite_exists(sprite_index)&&is_undefined(on_step)&&is_undefined(on_draw)) _blank++;
        scrHMGameplayCheck(_blank==0,"natural loop clustering creates no bare CustomEnemy shells");
    }
    if(mode=="night109" && ticks>=30 && ticks<220 && ticks mod 20==0) with(enemy) scr_hit(id,10000,HitId.Player);
    if(mode=="night109" && ticks==280) {
        var _state=[];with(enemy) array_push(_state,{type:object_get_name(object_index),name:self[$ "name"],hp:hp,spr:sprite_index,idle:self[$ "spr_idle"],step:self[$ "on_step"],x:x,y:y});
        show_debug_message("HARDMODE NIGHT109 REMAINING "+json_stringify(_state));
        var _ghost=0;with(enemy) if(hp>0&&!sprite_exists(sprite_index)&&is_undefined(self[$ "on_draw"])) _ghost++;
        scrHMGameplayCheck(_ghost==0,"night desert real damage leaves no unrendered enemy receiver");
        if(GameCont.loops==0) {
            scrHMGameplayCheck(instance_number(enemy)==0,"non-loop night wave clears all actual enemies");
            scrHMGameplayCheck(instance_exists(Portal),"night desert natural clear opens an exit");
        }
    }
    if(mode=="empty109" && ticks==10) {
        // Simulate the last enemy's real replacement/delete path, after all
        // previous death animations have finished. Keep ordinary 1HP props.
        with(enemy) instance_destroy(id,false);
        with(becomenemy) instance_destroy(id,false);
        with(Corpse) alarm[0]=-1;
        with(Portal) instance_destroy(id,false);
        empty_player_x109=player.x;empty_player_y109=player.y;
    }
    if(mode=="empty109" && ticks>=10) {
        player.x=empty_player_x109;player.y=empty_player_y109;player.speed=0;
        if(instance_exists(Portal)) empty_seen109=true;
    }
    if(mode=="empty109" && ticks==130) {
        var _left=[];with(enemy) array_push(_left,{type:object_get_name(object_index),name:self[$ "name"],hp:hp});
        var _timers=[];with(Corpse) array_push(_timers,{alarm:alarm[0],marker:self[$ "hm_exit_corpse"],spr:sprite_index});
        show_debug_message("HARDMODE EMPTY109 "+json_stringify({left:_left,pending:scrHMPendingBoss(),timers:_timers,timer:variable_instance_get(HMWorld,"hm_empty_exit109")}));
        scrHMGameplayCheck(instance_number(enemy)==0&&(self[$ "empty_seen109"]??false),"empty natural night encounter repairs expired/missing exit alarm without killing anything");
    }
    if(mode=="titank109" && ticks==20) {
        scrHMGameplayLane107();
        with(HMWorld) hm_bosses_titank_mod_gml_titank_create(other.player.x+120,other.player.y);
    }
    if(mode=="titank109" && ticks>=350) {
        var _tank=noone;with(CustomEnemy) if(name=="titank") _tank=id;
        if(instance_exists(_tank)) {
            if(!(self[$ "jump_killed109"]??false) && _tank.lastatk==1 && _tank.z>250) {
                var _foot=_tank.hm_feet[0];with(_foot) scr_hit(id,10000,HitId.Player);
                jump_killed109=true;jump_deadline109=ticks+150;
            }
            if(self[$ "jump_killed109"]??false) if(ticks==jump_deadline109) {
                show_debug_message("HARDMODE TITANK109 RECOVER "+json_stringify({z:_tank.z,start:_tank.zstart,canmove:_tank.canmove,last:_tank.lastatk}));
                scrHMGameplayCheck(_tank.hp==_tank.legs-1,"actual jump damage destroys a leg without killing the body");
                scrHMGameplayCheck(self[$ "jump_recovered109"]??false,"jump lands and recovers movement after takeoff leg loss");
                jump_checked109=true;
            }
            if((self[$ "jump_killed109"]??false) && _tank.canmove==1 && abs(_tank.z-_tank.zstart)<1) jump_recovered109=true;
            if(ticks mod 100==0) show_debug_message("HARDMODE TITANK109 "+json_stringify({tick:ticks,z:_tank.z,attack:_tank.lastatk,canmove:_tank.canmove,hp:_tank.hp}));
        }
    }
    if(mode=="titank109" && ticks==1100) scrHMGameplayCheck(self[$ "jump_checked109"]??false,"natural Titank performed and recovered its tested jump");
    if(mode=="guardian109" && ticks==10) {
        guardian109=hm_bosses_guardianboss_mod_gml_guardianboss_create(player.x+64,player.y);
    }
    if(mode=="guardian109" && ticks==100) {
        var _dark=0;with(HMBinding) if(hm_code==scrHMScriptRef(hm_bosses_guardianboss_mod_gml_guardiandark_draw)) _dark++;
        scrHMGameplayCheck(_dark==1,"guardian uses one dark arena renderer");
        var _bad=0;with(hitme) if(depth>-9) _bad++;
        scrHMGameplayCheck(_bad==0,"guardian entities are naturally above its dark layer without repeated Draw callbacks");
        with(CustomEnemy) if(name=="guardianboss") {hp=0;instance_destroy();}
    }
    if(mode=="guardian109" && ticks==300) {
        var _left=0;with(GameObject) if(!is_undefined(self[$ "hm_guard_depth109"])) _left++;
        scrHMGameplayCheck(_left==0,"guardian death restores temporary entity depths");
    }
    if(mode=="wall109" && ticks==15) {
        TopCont.darkness=0;
        var _transition=0,_plain_bad=0,_roof_bad=0,_bad=[];
        with(Wall) if(self[$ "hm_interior_wall"]??false) {
            var _tile=collision_point(x+8,y+8,TopSmall,false,true);
            if(scrHMPlainWall106()) {if(instance_exists(_tile)) {_plain_bad++;if(array_length(_bad)<10)array_push(_bad,[x,y,"plain",_tile.x,_tile.y]);}}
            else {
                _transition++;
                if(!instance_exists(_tile) || !scrHMTransitionRoof109()) {_roof_bad++;if(array_length(_bad)<10)array_push(_bad,[x,y,"roof",position_meeting(x,y,Floor)]);}
            }
        }
        show_debug_message("HARDMODE WALL109 "+json_stringify({transition:_transition,plain_bad:_plain_bad,roof_bad:_roof_bad,bad:_bad}));
        scrHMGameplayCheck(_transition>0,"final terrain contains a synthetic transition ring");
        scrHMGameplayCheck(_plain_bad==0&&_roof_bad==0,"transition lies outside authored edge, without detailed roof overpaint or a third ring");
    }
    if(mode=="profile109" && ticks==10) {
        scrHMGameplayLane107();
        var _owners=[];
        repeat(160) {
            var _owner=instance_create(player.x+32,player.y,CustomObject);
            with(_owner) scrHMBindDraw(hm_enemies_mod_gml_bigcrystaltopdraw,0);
            array_push(_owners,_owner);
        }
        var _count=instance_number(HMBinding),_cache_time=get_timer();
        repeat(8) for(var _i=0;_i<array_length(_owners);++_i) with(_owners[_i]) scrHMBindDraw(hm_enemies_mod_gml_bigcrystaltopdraw,0);
        _cache_time=get_timer()-_cache_time;
        var _scan_time=get_timer(),_matched=0;
        repeat(8) for(var _i=0;_i<array_length(_owners);++_i) {
            var _who=_owners[_i];
            with(HMBinding) if(creator==_who && hm_code==scrHMScriptRef(hm_enemies_mod_gml_bigcrystaltopdraw)) {_matched++;break;}
        }
        _scan_time=get_timer()-_scan_time;
        scrHMGameplayCheck(instance_number(HMBinding)==_count&&_matched==1280,"cached binding lookup reuses exactly one renderer per owner");
        show_debug_message("HARDMODE PROFILE109 "+json_stringify({rate:rate,owners:160,lookups:1280,cached_us:_cache_time,old_scan_us:_scan_time,bindings:_count}));
        for(var _i=0;_i<array_length(_owners);++_i) instance_destroy(_owners[_i],false);
        with(HMBinding) instance_destroy(id,false);
    }
    if(mode=="throneseed109" && ticks==10) {
        var _flags=[];with(Floor) if(self[$ "nokill"]??false) array_push(_flags,[x,y]);
        var _bosses=[];with(NothingInactive) array_push(_bosses,{x:x,y:y,alpha:image_alpha,visible:visible,floor:distance_to_object(Floor)});
        show_debug_message("HARDMODE THRONE SEED109 "+json_stringify({flags:_flags,bosses:_bosses,area:GameCont.area,sub:GameCont.subarea}));
        scrHMGameplayCheck(instance_number(NothingInactive)==1,"throne generation retains exactly one first-stage throne");
        with(NothingInactive) scrHMGameplayCheck(visible&&image_alpha==1&&distance_to_object(Floor)<48,"first throne has visible art on the real arena");
        with(NothingInactive) instance_destroy(id,false);
        with(Floor) nokill=0;
        repeat(3) scrHMThroneEntrance109();
        scrHMGameplayCheck(instance_number(NothingInactive)==1,"finalization recovers a missing seed-dependent initial throne exactly once");
        var _active=instance_create(NothingInactive.x,NothingInactive.y,BecomeNothing);
        instance_destroy(NothingInactive,false);scrHMThroneEntrance109();
        scrHMGameplayCheck(!instance_exists(NothingInactive),"finalization never resurrects first stage over an active phase transition");
        instance_destroy(_active,false);scrHMThroneEntrance109();
    }
    if(mode=="throneseed109" && ticks==80) scrHMGameplayCheck(instance_exists(NothingInactive),"initial throne persists before player activation");
    if(mode=="throneroute109" && room_ticks==10) {
        if(!(self[$ "throne_requested109"]??false)) {
            throne_requested109=true;GameCont.can_advance_stage=true;GameCont.is_level_ended=true;room_restart();
        } else {
            scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("throne"),"actual 7-4 finish selects the Hardmode throne arena");
            scrHMGameplayCheck(instance_number(NothingInactive)==1,"palace-to-throne room transition preserves exactly one initial throne");
            with(NothingInactive) scrHMGameplayCheck(visible&&image_alpha==1&&distance_to_object(Floor)<48,"transition throne is visible on generated terrain");
        }
    }
    if(mode=="buffgator109" && ticks==15) {
        scrHMGameplayLane107();var _added=0;
        // An idle player can touch the natural 2-2 crown entrance during the
        // settling frames. This isolated population probe uses its scenario.
        var _parts=string_split(scenario,",");
        GameCont.area=scrHMAreaResolve(_parts[0]);GameCont.subarea=real(_parts[1]);
        repeat(320) {var _g=scrHMLoopBuffGator109(player.x+64,player.y);if(instance_exists(_g)) {_added++;instance_destroy(_g,false);}}
        show_debug_message("HARDMODE BUFFGATOR109 "+json_stringify({added:_added,area:GameCont.area,sub:GameCont.subarea,loop:GameCont.loops,wall:position_meeting(player.x+64,player.y,Wall)}));
        scrHMGameplayCheck(_added>0&&_added<50,"requested loop area has bounded BuffGator additions");
        GameCont.loops=0;var _base=instance_number(BuffGator);
        repeat(120) scrHMLoopBuffGator109(player.x+64,player.y);
        scrHMGameplayCheck(instance_number(BuffGator)==_base,"new BuffGator population is loop-only");
    }
}

function scrHMGameplayRender109() {
    if(!surface_exists(application_surface)) return;
    if(mode=="requests109" && ticks==20) {
        var _saved=[GameCont.area,GameCont.subarea,GameCont.waypnt,GameCont.waysub,GameCont.waylps,GameCont.waypoints];
        GameCont.area=scrHMAreaResolve("palace");GameCont.subarea=3;
        GameCont.waypnt=[1,1,scrHMAreaResolve("nightdesert"),scrHMAreaResolve("scorpionboss"),scrHMAreaResolve("sewers"),3,scrHMAreaResolve("ravenboss"),scrHMAreaResolve("junkyard"),scrHMAreaResolve("caves"),scrHMAreaResolve("city"),scrHMAreaResolve("labs"),scrHMAreaResolve("elevator"),scrHMAreaResolve("palace")];
        GameCont.waysub=[1,3,4,5,3,2,3,5,3,5,2,3,3];
        GameCont.waylps=array_create(13,0);GameCont.waypoints=13;
        surface_set_target(application_surface);
        draw_set_color(c_black);draw_set_alpha(1);draw_rectangle(view_xview,view_yview,view_xview+view_width,view_yview+86,false);
        scrDrawRoadmap(view_xview+view_width/2,view_yview+48,13);
        surface_reset_target();
        surface_save(application_surface,game_directory+"roadmap-7-3.png");
        GameCont.area=_saved[0];GameCont.subarea=_saved[1];GameCont.waypnt=_saved[2];GameCont.waysub=_saved[3];GameCont.waylps=_saved[4];GameCont.waypoints=_saved[5];
    }
    if(array_contains(["wall109","guardian109","crystals109","water109"],mode) && array_contains([20,95,140],ticks))
        surface_save(application_surface,game_directory+mode+"-"+string(ticks)+"-"+string(age)+".png");
}

function scrHMGameplayRequests109() {
    if(mode=="rats109" && ticks==10) {
        scrHMGameplayLane107();
        scrHMGameplayCheck(scrHMRatRevive109(),"rat revival defaults to enabled");
        scrHMRatToggle109();
        rat109=instance_create(player.x+64,player.y,Rat);
    }
    if(mode=="rats109" && ticks==14) {
        scrHMGameplayCheck((rat109[$ "infected"]??0)==0,"disabled rat has no borrowed revival health");
        with(rat109) scr_hit(id,1000,HitId.Player);
    }
    if(mode=="rats109" && ticks==22) {
        scrHMGameplayCheck(!instance_exists(FastRat),"actual rat death cannot revive when setting is off");
        scrHMRatToggle109();rat109=instance_create(player.x+64,player.y,Rat);
    }
    if(mode=="rats109" && ticks==26) {
        scrHMGameplayCheck(rat109.infected==1,"re-enabled setting restores original infected lifecycle");
        var _hp=rat109.hp;scrHMRatToggle109();
        scrHMGameplayCheck(rat109.hp==_hp-6,"turning off restores the living rat's underlying health");
        scrHMRatToggle109();
    }
    if(mode=="rats109" && ticks==30) {
        scrHMGameplayCheck(rat109.infected==1,"existing rats can be re-enabled without adding health repeatedly");
        with(rat109) scr_hit(id,1000,HitId.Player);
    }
    if(mode=="rats109" && ticks==40) {
        scrHMGameplayCheck(instance_exists(FastRat),"enabled rat death retains original green rat revival");
        var _saved=string_split(scrHMStringLoad("hardsave.txt"),"*");
        scrHMGameplayCheck(array_length(_saved)==13&&_saved[8]=="1","ninth field persists default-enabled rat revival");
        scrHMRatToggle109();_saved=string_split(scrHMStringLoad("hardsave.txt"),"*");
        scrHMGameplayCheck(_saved[8]=="0","disabled rat revival persists to disk");
    }
    if(mode=="rats109" && ticks==42) {
        scrHMStringSave("1*1*1*1*1*1*1*1","hardsave.txt");
        hm_options_mod_gml_basicload();
    }
    if(mode=="rats109" && ticks==47) {
        scrHMGameplayCheck(scrHMRatRevive109(),"old eight-field settings migrate to enabled revival");
        scrHMStringSave("1*1*1*1*1*1*1*1*0","hardsave.txt");
        hm_options_mod_gml_basicload();
    }
    if(mode=="rats109" && ticks==53) {
        scrHMGameplayCheck(!scrHMRatRevive109(),"real loader restores disabled ninth-field setting");
        scrHMRatToggle109();
    }
    if(mode=="requests109" && ticks==10) {
        scrHMGameplayLane107();
        var _cases=[[1,3,2],["nightdesert",1,3],["scorpionboss",1,4],
            ["sewers",3,7],["junkyard",4,11],["city",5,20],["elevator",1,23],
            ["palace",3,26],["palace",4,27],["throne",1,28]];
        for(var _i=0;_i<array_length(_cases);++_i) {
            var _c=_cases[_i],_position=scrHMRoutePosition109(scrHMAreaResolve(_c[0]),_c[1]);
            scrHMGameplayCheck(_position[0]==_c[2]&&_position[1]==0,"Hardmode progress maps real main-line stage "+string(_c[0])+"/"+string(_c[1]));
        }
        scrHMGameplayCheck(scrHMRoutePosition109(scrHMAreaResolve("venuz"),12,11)[0]==11,"Venus branch remains at its real main-line entrance");
        var _can=instance_create(player.x+48,player.y,RogueChest);
        var _n=instance_number(RadChest);with(_can) repeat(10)scrHMRogueCanisters109();
        scrHMGameplayCheck(instance_exists(_can)&&instance_number(RadChest)==_n+1,"Rogue retains strike canister and receives one rad canister without repeats");
        with(RadChest) scrHMGameplayCheck(!place_meeting(x,y,Wall),"additional Rogue canister is reachable off the walls");
        draw_align(fa_right,fa_middle);scrDrawInteractionHUD(player);
        scrHMGameplayCheck(draw_get_halign()==fa_right&&draw_get_valign()==fa_middle,"interaction text owns and restores draw alignment");
    }
    if(mode=="minigunner109" && ticks==10) {
        scrHMGameplayLane107();
        var _n=0;repeat(320) {var _g=scrHMLoopMinigunner109(player.x+64,player.y);if(instance_exists(_g)) {_n++;instance_destroy(_g,false);}}
        scrHMGameplayCheck(_n>0&&_n<40,"loop junkyard population includes pictured Minigunner with bounded weight");
        gunner109=hm_enemies_mod_gml_Minigunner_create(player.x+80,player.y);
        gunner109.gunangle=180;var _before=instance_number(EnemyBullet4);
        with(gunner109)scrHMMinigunnerShot109();
        scrHMGameplayCheck(instance_number(EnemyBullet4)==_before+1,"non-Venus Minigunner uses a native sniper bullet");
        with(EnemyBullet4)scrHMGameplayCheck(damage==3&&team==1&&image_alpha==1,"sniper round retains native damage, visibility and enemy team");
        with(gunner109) {alrm1=0;alrm2=1;activated=1;}
    }
    if(mode=="minigunner109" && ticks==100) {
        scrHMGameplayCheck(gunner109.firing==1,"real source firing continuation runs outside Venus");
        var _trail=0;with(Effect)if(name=="venuzpistoltrail")_trail++;
        scrHMGameplayCheck(_trail==0,"non-Venus actual firing uses no Venus hitscan trail");
    }
    if(mode=="venusyc109" && GameCont.area==scrHMAreaResolve("venuz") && GameCont.subarea==12 && ticks>500) {
        scrHMGameplayCheck(!instance_exists(YungVenuzCouch)&&!instance_exists(ChestOpen),"Y.C final boss remains free of prior lounge art");
        goal_ticks=ticks;
    }
}

// Synthetic wheel samples enter the same merge function as live Windows
// mouse input. The actual Player Step event performs and consumes the swap.
function scrHMGameplayWindows110() {
    if(ticks!=60) return;
    show_debug_message("HARDMODE WHEEL CONTEXT "+json_stringify({paused:UberCont.paused,want_pause:UberCont.want_pause,blocked:UberCont.block_input_frames,typing:scr_keyboard_is_typing(),overlay:is_mouse_over_debug_overlay(),locked:scrGameIsLockState(),settings:instance_exists(MenuOptions),pause_button:instance_exists(PauseButton)}));
    var _p=player;
    var _keyboard=UberCont.opt_keyboard,_gamepad=UberCont.opt_gamepad;
    UberCont.opt_keyboard=true;UberCont.opt_gamepad=false;
    _p.wep=wep_revolver;_p.bwep=wep_shotgun;_p.can_swap=true;
    KeyCont.press_swap[0]=false;KeyCont.hold_swap[0]=false;
    scrDesktopWheelSwap(0,false,false);
    scrHMGameplayCheck(!KeyCont.press_swap[0],"no notch does not swap");
    scrDesktopWheelSwap(0,true,false);
    scrHMGameplayCheck(KeyCont.press_swap[0],"wheel up produces normal swap action");
    with(_p) event_perform(ev_step,ev_step_normal);
    scrHMGameplayCheck(_p.wep==wep_shotgun&&_p.bwep==wep_revolver,"wheel up swaps actual equipped weapons");
    scrHMGameplayCheck(!KeyCont.press_swap[0],"Player consumes wheel swap");
    with(_p) event_perform(ev_step,ev_step_normal);
    scrHMGameplayCheck(_p.wep==wep_shotgun,"extra render step cannot repeat a consumed swap");
    scrDesktopWheelSwap(0,false,true);
    with(_p) event_perform(ev_step,ev_step_normal);
    scrHMGameplayCheck(_p.wep==wep_revolver,"wheel down swaps actual equipped weapons");
    repeat(8) {
        scrDesktopWheelSwap(0,true,false);
        with(_p) event_perform(ev_step,ev_step_normal);
    }
    scrHMGameplayCheck(_p.wep==wep_revolver,"successive notches each swap once");
    KeyCont.press_swap[0]=true;
    scrDesktopWheelSwap(0,true,true);
    with(_p) event_perform(ev_step,ev_step_normal);
    scrHMGameplayCheck(_p.wep==wep_shotgun,"key and both wheel directions in one frame merge into one swap");
    scrHMGameplayCheck(!KeyCont.press_swap[0],"combined action consumed once");
    _p.can_swap=false;
    scrDesktopWheelSwap(0,false,true);
    with(_p) event_perform(ev_step,ev_step_normal);
    scrHMGameplayCheck(_p.wep==wep_shotgun,"player unable to swap retains weapon");
    _p.can_swap=true;KeyCont.press_swap[0]=false;
    _p.bwep=0;
    scrDesktopWheelSwap(0,false,true);
    with(_p) event_perform(ev_step,ev_step_normal);
    scrHMGameplayCheck(_p.wep==wep_shotgun,"single weapon cannot be replaced with empty slot");
    KeyCont.press_swap[0]=false;_p.bwep=wep_revolver;
    UberCont.paused=true;
    scrDesktopWheelSwap(0,true,false);
    scrHMGameplayCheck(!KeyCont.press_swap[0],"paused wheel is discarded");
    UberCont.paused=false;UberCont.want_pause=1;
    scrDesktopWheelSwap(0,true,false);
    scrHMGameplayCheck(!KeyCont.press_swap[0],"pending pause wheel is discarded");
    UberCont.want_pause=0;UberCont.block_input_frames=1;
    scrDesktopWheelSwap(0,true,false);
    scrHMGameplayCheck(!KeyCont.press_swap[0],"blocked input wheel is discarded");
    UberCont.block_input_frames=0;global.console_active=true;
    scrDesktopWheelSwap(0,true,false);
    scrHMGameplayCheck(!KeyCont.press_swap[0],"console wheel is discarded");
    global.console_active=false;UberCont.opt_gamepad=true;
    scrDesktopWheelSwap(0,true,false);
    scrHMGameplayCheck(!KeyCont.press_swap[0],"controller mode does not consume desktop wheel");
    UberCont.opt_gamepad=false;UberCont.opt_keyboard=false;
    scrDesktopWheelSwap(0,true,false);
    scrHMGameplayCheck(!KeyCont.press_swap[0],"touch mode does not consume desktop wheel");
    UberCont.opt_keyboard=true;
    var _menu=instance_create(0,0,MenuOptions);
    scrDesktopWheelSwap(0,true,false);
    scrHMGameplayCheck(!KeyCont.press_swap[0],"settings wheel is discarded");
    instance_destroy(_menu);
    KeyCont.press_swap[0]=false;KeyCont.hold_swap[0]=false;
    UberCont.opt_keyboard=_keyboard;UberCont.opt_gamepad=_gamepad;
}

function scrHMGameplayRepairs110() {
    if(mode=="maps110" && ticks==30) {
        var _budget=HMWorld.hm_map_budget110;
        scrHMGameplayCheck(_budget.area==GameCont.area&&_budget.loops==GameCont.loops,"actual generation uses the current area's loop budget");
        scrHMGameplayCheck(_budget.eligible,"procedural map opts into loop expansion");
        scrHMGameplayCheck(_budget.goal==ceil(_budget.base*(1+.2*min(GameCont.loops,5))),"first FloorMaker receives the expanded floor budget");
        scrHMGameplayCheck(instance_number(Floor)>=_budget.goal,"actual generator completes the expanded playable floor budget");
        with(player) scrHMGameplayCheck(distance_to_object(Floor)<32,"expanded map retains a playable player spawn");
        var _l=1000000000,_r=-1000000000,_t=1000000000,_b=-1000000000;
        with(Floor) {_l=min(_l,x);_r=max(_r,x);_t=min(_t,y);_b=max(_b,y);}
        show_debug_message("HARDMODE MAP110 "+json_stringify({budget:_budget,floors:instance_number(Floor),bounds:[_l,_t,_r,_b]}));
        scrHMGameplayCheck(!scrHMLoopMapEligible110(scrHMAreaResolve("throne"),1)
            && !scrHMLoopMapEligible110(scrHMAreaResolve("venuz"),1)
            && !scrHMLoopMapEligible110(area_vault,1),"scripted throne, Venus and crown-vault layouts retain authored dimensions");
    }
    if(mode=="vault110" && ticks>=goal_ticks)
        scrHMGameplayCheck((self[$ "vault_phase110"]??0)==3,"vault round trip reaches its final phase before the test ends");
    if(mode=="walls110" && ticks==30) {
        var _pairs=[[sprWall0Top,#6a7aaf],[sprWall1Top,#af8f6a],[sprWall2Top,#4c5946],
            [sprWall3Top,#8a969e],[sprWall4Top,#8152bc],[sprWall5Top,#b4bdc5],
            [sprWall6Top,#091c20],[sprWall7Top,#611d24],[sprWall100Top,#433523],
            [sprWall101Top,#51d1c8],[sprWall102Top,#a04b63],[sprWall103Top,#eef0f2],
            [sprWall104Top,#ff9c23],[sprWall105Top,#2a900c],[sprWall106Top,#f5fafb],
            [sprWall107Top,#eef0f2]];
        for(var _i=0;_i<array_length(_pairs);++_i)
            scrHMGameplayCheck(scrHMWallColour110(_pairs[_i][0])==_pairs[_i][1],"plain wall matches NTTE shared-area colour "+string(_i));
        var _plain=noone;
        with(Wall) if(scrHMPlainWall106()) {_plain=id;break;}
        scrHMGameplayCheck(instance_exists(_plain),"actual generated outer collision blocks exist");
        var _box=[_plain.bbox_left,_plain.bbox_top,_plain.bbox_right,_plain.bbox_bottom];
        var _mask=_plain.mask_index,_count=instance_number(Wall);
        with(_plain) repeat(32) scrHMWallColour110(topspr);
        scrHMGameplayCheck(instance_number(Wall)==_count&&_plain.mask_index==_mask,"colour lookups preserve wall identities and masks");
        scrHMGameplayCheck(_plain.bbox_left==_box[0]&&_plain.bbox_top==_box[1]&&_plain.bbox_right==_box[2]&&_plain.bbox_bottom==_box[3],"colour changes preserve exterior collision bounds");
        scrHMGameplayCheck(collision_point((_box[0]+_box[2])/2,(_box[1]+_box[3])/2,Wall,false,false)!=noone,"deep outer wall still blocks movement");
    }
    if(mode=="throne110" && ticks==30) {
        scrHMGameplayCheck(instance_number(NothingInactive)==1,"natural throne generation creates one initial boss");
        var _idle=instance_find(NothingInactive,0);
        var _before=[_idle.x,_idle.y];
        // Reproduce a stale seed and an already-created throne whose native
        // reset coordinates point away from the arena.
        with(Floor) nokill=1;
        with(_idle) {x=500; y=500;xstart=x;ystart=y;visible=false;image_alpha=0;}
        scrHMThroneSeed110();
        var _seeds=0;with(Floor) if(self[$ "nokill"]??false) _seeds++;
        scrHMGameplayCheck(_seeds==1,"seed normalization retains only the actual spawn anchor");
        repeat(3) scrHMThroneEntrance110();
        scrHMGameplayCheck(instance_number(NothingInactive)==1,"initial placement deduplicates without adding bosses");
        with(_idle) event_perform(ev_step,ev_step_normal);
        scrHMGameplayCheck(point_distance(_idle.x,_idle.y,_before[0],_before[1])<1,"boss remains anchored after its real native Step reset");
        scrHMGameplayCheck(_idle.visible&&_idle.image_alpha==1&&_idle.mask_index==mskNothingInactive,"final boss art and collision are restored before combat");
        with(_idle) scrHMGameplayCheck(distance_to_object(Floor)<48,"boss is located on actual arena floor");
        instance_destroy(_idle,false);
        scrHMThroneEntrance110();
        scrHMGameplayCheck(instance_number(NothingInactive)==1,"post-cleanup finalization repairs a missing initial boss");
        var _transition=instance_create(NothingInactive.x,NothingInactive.y,BecomeNothing);
        instance_destroy(NothingInactive,false);scrHMThroneEntrance110();
        scrHMGameplayCheck(!instance_exists(NothingInactive),"active phase transition never resurrects an initial boss");
        instance_destroy(_transition,false);scrHMThroneEntrance110();
    }
    if(mode=="vault110" && room_ticks==30) {
        var _phase=self[$ "vault_phase110"]??0;
        if(_phase==0) {
            scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("palace")&&GameCont.subarea==4,"test starts at the real 7-4 crown altar");
            scrHMGameplayCheck(instance_number(ProtoStatue)==1,"7-4 supplies exactly one altar");
            with(ProtoStatue) {rad=25;instance_destroy();}
            var _entrance=noone;with(Portal) if(type==3) {_entrance=id;break;}
            scrHMGameplayCheck(instance_exists(_entrance)&&_entrance.hm_destination107==area_vault,"charged altar creates an explicit crown-vault portal");
            scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("palace"),"opening altar does not mutate current combat area");
            start_loops110=GameCont.loops;vault_phase110=1;
            GameCont.can_advance_stage=true;GameCont.skillpoints=0;GameCont.ultrapoints=0;
            with(_entrance) event_perform(ev_alarm,1);
        } else if(_phase==1) {
            scrHMGameplayCheck(GameCont.area==area_vault&&GameCont.subarea==1,"real portal and room lifecycle enter the vault, not the throne");
            scrHMGameplayCheck(GameCont.crownvisits==1&&GameCont.loops==start_loops110,"vault visit counts once without advancing loop");
            scrHMGameplayCheck(instance_exists(CrownPickup)&&!instance_exists(NothingInactive),"vault contains a crown instead of a throne");
            scrHMGameplayCheck(GameCont.lastarea==scrHMAreaResolve("palace")&&GameCont.lastsubarea==4,"vault retains the 7-4 return waypoint");
            with(CrownPickup) instance_destroy();
            var _exit=instance_create(player.x+64,player.y,Portal);_exit.type=3;
            vault_phase110=2;GameCont.can_advance_stage=true;
            with(_exit) event_perform(ev_alarm,1);
        } else if(_phase==2) {
            scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("throne"),"leaving 7-4 vault resumes the next mainline throne arena");
            scrHMGameplayCheck(instance_number(NothingInactive)==1,"vault return generates exactly one throne boss");
            scrHMGameplayCheck(GameCont.crownvisits==1&&GameCont.loops==start_loops110,"return does not consume an extra vault visit or loop");
            vault_phase110=3;
        }
    }
}

// Measure actual physical frames, not the requested room speed or fps_real.
function scrHMPerf111Manual() { x+=2; }
function scrHMPerf111ProbeDraw() {
    var _matrix=matrix_get(matrix_world),_shown=x+_matrix[12];
    if(self[$ "hm_draw_started111"]??false) {
        if(abs(_shown-hm_shown111)>.01) hm_shown_moves111++;
        hm_shown_max_delta111=max(hm_shown_max_delta111,abs(_shown-hm_shown111));
    } else {hm_draw_started111=true;hm_shown_moves111=0;hm_shown_max_delta111=0;}
    hm_shown111=_shown;
    draw_sprite(sprite_index,0,x,y);
}
function scrHMPerf111Frame() {
    if(mode!="perf111" || ticks<15) return;
    if(!(self[$ "perf_started111"]??false)) {
        perf_started111=true;perf_frames111=0;perf_draws111=0;perf_intervals111=[];
        perf_start111=get_timer();perf_last111=perf_start111;perf_step_start111=ticks;
        perf_cpu111=[];perf_manual_moves111=0;perf_manual_last111=0;
        perf_probe111=instance_create(20000,20000,CustomObject);
        perf_probe111.on_step=scrHMPerf111Manual;perf_probe111.speed=0;
        perf_probe111.on_draw=scrHMPerf111ProbeDraw;
        perf_probe111.sprite_index=sprBanditIdle;perf_probe111.image_speed=0;
        perf_manual_last111=perf_probe111.x;
    }
    var _now=get_timer();
    if(perf_frames111>0) array_push(perf_intervals111,_now-perf_last111);
    perf_last111=_now;perf_frames111++;
    array_push(perf_cpu111,_now-hm_frame_start106);
    if(perf_probe111.x!=perf_manual_last111) perf_manual_moves111++;
    perf_manual_last111=perf_probe111.x;
    if(ticks>=goal_ticks-1 && !(self[$ "perf_done111"]??false)) {
        perf_done111=true;
        var _elapsed=(_now-perf_start111)/1000000;
        // array_sort mutates arrays; read the original reference afterwards.
        array_sort(perf_intervals111,true);array_sort(perf_cpu111,true);
        show_debug_message("HARDMODE PERF111 "+json_stringify({rate:rate,frames:perf_frames111,
            draws:perf_draws111,elapsed:_elapsed,measured_fps:(perf_frames111-1)/_elapsed,
            logic_ticks:ticks-perf_step_start111,manual_move_frames:perf_manual_moves111,
            rendered_move_frames:perf_probe111.hm_shown_moves111,
            maximum_rendered_delta:perf_probe111.hm_shown_max_delta111,
            median_interval_us:perf_intervals111[floor(array_length(perf_intervals111)/2)],
            p95_interval_us:perf_intervals111[floor(array_length(perf_intervals111)*.95)],
            median_cpu_us:perf_cpu111[floor(array_length(perf_cpu111)/2)],
            p95_cpu_us:perf_cpu111[floor(array_length(perf_cpu111)*.95)]}));
        scrHMGameplayCheck(abs((perf_frames111-1)/_elapsed-rate)<3,"actual measured frame rate matches the requested 30/60 rate");
        scrHMGameplayCheck(abs(perf_draws111-perf_frames111)<=2,"physical frames are actually drawn");
        scrHMGameplayCheck(perf_probe111.hm_shown_moves111>=perf_frames111-3,"manual movement changes its rendered position every physical frame");
        scrHMGameplayCheck(perf_probe111.hm_shown_max_delta111<=60/rate+.01,"manual movement is evenly spread without increasing simulation speed");
    }
}
function scrHMPerf111Draw() {
    if(mode=="perf111" && (self[$ "perf_started111"]??false)) perf_draws111++;
}

function scrHMGameplayRepairs111() {
    if(mode=="exploguardian111" && ticks==20) {
        scrHMGameplayLane107();
        with(projectile) instance_destroy(id,false);
        var _e=instance_create(player.x+64,player.y,ExploGuardian);
        _e.target=player;_e.charge=1;
        with(_e) event_perform(ev_alarm,2);
        scrHMGameplayCheck(instance_number(ExploguardianBullet)==26,"real attack event emits the desktop's 26 projectiles");
        var _angles=[];
        with(ExploguardianBullet) {
            array_push(_angles,direction);
            scrHMGameplayCheck(abs(speed-10*timescale)<.001&&team==_e.team&&hitid==_e.hitid,"attack projectile retains speed, team and hit attribution");
        }
        array_sort(_angles,true);
        for(var _i=0;_i<26;++_i) scrHMGameplayCheck(abs(((_angles[(_i+1) mod 26]-_angles[_i]+360) mod 360)-360/26)<.001,"attack ring has desktop angular spacing");
        with(projectile) instance_destroy(id,false);
        _e.charge=1;instance_destroy(_e);
        scrHMGameplayCheck(instance_number(ExploguardianBullet)==14,"charged death retains its distinct desktop fourteen-shot burst");
        with(projectile) instance_destroy(id,false);
        _e=instance_create(player.x+64,player.y,ExploGuardian);_e.charge=0;instance_destroy(_e);
        scrHMGameplayCheck(instance_number(ExploguardianBullet)==0,"uncharged death emits no extra burst");
    }
    if(mode=="water111" && ticks==30) {
        var _wet=0,_linked=0;
        with(Floor) if(traction==2) {_wet++;if(instance_exists(self[$ "hm_water_surface111"]??noone)) _linked++;}
        var _surfaces=0;with(CustomObject) if(name=="sewagefloor") _surfaces++;
        show_debug_message("HARDMODE WATER111 "+json_stringify({wet:_wet,linked:_linked,surfaces:_surfaces}));
        scrHMGameplayCheck(_wet==_linked&&_surfaces>=_wet,"every generated water tile links its real visual surface");
        scrHMGameplayLane107();
        var _f=instance_create(16001,16003,Floor);_f.traction=2;
        var _surface=instance_create(_f.x,_f.y,CustomObject);
        _surface.name="sewagefloor";_surface.sprite_index=sprHM_areas_sewers_area_4;
        _surface.image_xscale=.8;_surface.image_yscale=.8;
        with(_surface) scrHMWaterSurface111();
        HMWorld.hm_water_map=undefined;
        scrHMGameplayCheck(scrHMWaterAt(16017,16004),"plain water surface starts at its exact rectangle");
        _surface.sprite_index=sprHM_areas_sewers_area_3;
        scrHMGameplayCheck(!scrHMWaterAt(16017,16009.39)&&scrHMWaterAt(16017,16009.41),"delayed shoreline sprite excludes its 6.4px bank without a floor-count change");
        player.x=16017;player.y=16007;player.speed=0;
        with(player) {scrHMSwimLeave();scrHMSwimPlayer105();}
        scrHMGameplayCheck(!player.swimming&&player.image_alpha==1,"standing on visible bank has no swimming renderer");
        player.y=16012;
        with(player) scrHMSwimPlayer105();
        scrHMGameplayCheck(player.swimming&&player.image_alpha==0,"actual water foot point still enters swimming");
        player.y=16007;
        with(player) scrHMSwimPlayer105();
        scrHMGameplayCheck(!player.swimming&&player.image_alpha==1,"return to bank restores the player immediately");
        var _dry=instance_create(16017,16012,FloorExplo);HMWorld.hm_water_map=undefined;
        scrHMGameplayCheck(!scrHMWaterAt(16020,16014),"dry explosion patch still takes priority over water");
        instance_destroy(_dry,false);instance_destroy(_surface,false);instance_destroy(_f,false);
    }
    if(mode=="altar111" && ticks==30) {
        var _allowed=GameCont.area==scrHMAreaResolve("palace")&&GameCont.subarea==4;
        scrHMGameplayCheck(instance_number(ProtoStatue)==(_allowed?1:0),"real generation places exactly one altar only in 7-4");
        var _area=GameCont.area,_sub=GameCont.subarea,_visits=GameCont.crownvisits;
        with(ProtoStatue) instance_destroy(id,false);
        var _areas=[area_desert,area_scrapyards,area_city,area_palace,scrHMAreaResolve("city"),scrHMAreaResolve("sewers")];
        for(var _i=0;_i<array_length(_areas);++_i) {
            GameCont.area=_areas[_i];GameCont.subarea=min(scrAreaGetMaxSubarea(GameCont.area)-1,ceil(scrAreaGetMaxSubarea(GameCont.area)/2));
            GameCont.crownvisits=0;
            event_perform_object(GenCont,ev_alarm,2);
            scrHMCrownAltar109();
            scrHMGameplayCheck(!instance_exists(ProtoStatue),"old natural altar event cannot place outside 7-4 "+string(_areas[_i]));
        }
        GameCont.area=scrHMAreaResolve("palace");GameCont.subarea=4;
        GameCont.crownvisits=3;scrHMCrownAltar109();
        scrHMGameplayCheck(!instance_exists(ProtoStatue),"three prior vault visits prevent 7-4 altar");
        GameCont.crownvisits=2;scrHMCrownAltar109();scrHMCrownAltar109();
        scrHMGameplayCheck(instance_number(ProtoStatue)==1,"7-4 altar is unique with one remaining visit");
        with(ProtoStatue) instance_destroy(id,false);
        GameCont.area=_area;GameCont.subarea=_sub;GameCont.crownvisits=_visits;
    }
    if(array_contains(["cave111","music111"],mode) && ticks==10) {
        // Exercise native sighting/arrival instead of expecting boss music
        // before the encounter has started.
        var _boss=instance_find(HyperCrystal,0);
        scrHMGameplayCheck(instance_exists(_boss),"generated cave has its actual HyperCrystal");
        player.x=_boss.x+64;player.y=_boss.y;
        with(_boss) {target=other.player;intro=0;event_perform(ev_alarm,1);}
    }
    if(mode=="cave111" && ticks==20) {
        scrHMGameplayCheck(instance_exists(HyperCrystal),"cursed cave contains its actual boss");
        scrHMGameplayCheck(MusCont.song==musBoss6B&&audio_is_playing(musBoss6B),"cursed HyperCrystal plays its distinct boss music");
        cave_records111=[];
        with(Wall) if(self[$ "hm_plain106"]??false) array_push(other.cave_records111,[id,image_xscale,image_yscale]);
        scrHMGameplayCheck(array_length(cave_records111)>0,"conversion fixture includes compact collision walls");
        cave_kill111=true;
    }
    if(mode=="cave111" && ticks==50) with(HyperCrystal) hp=0;
    if(mode=="cave111" && ticks==300) {
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("caves"),"boss death restores ordinary cave area");
        var _walls=0,_wrong=0,_trans=0,_wrongtrans=0;
        with(Wall) {_walls++;if(topspr!=sprWall4Top||outspr!=sprWall4Out||sprite_index!=sprWall4Bot) _wrong++;}
        with(TopSmall) {_trans++;if(sprite_index!=sprWall4Trans) _wrongtrans++;}
        scrHMGameplayCheck(_walls>0&&_wrong==0,"every surviving wall face/top/outside uses normal cave sprites");
        scrHMGameplayCheck(_trans>0&&_wrongtrans==0,"every transition tile changes to normal cave sprites");
        for(var _i=0;_i<array_length(cave_records111);++_i) {
            var _r=cave_records111[_i],_wall=_r[0];
            scrHMGameplayCheck(instance_exists(_wall)&&_wall.image_xscale==_r[1]&&_wall.image_yscale==_r[2],"wall conversion preserves packed collision geometry");
        }
        show_debug_message("HARDMODE CAVE111 "+json_stringify({walls:_walls,wrong:_wrong,transitions:_trans,wrong_transitions:_wrongtrans,queue:array_length(HMWorld.hm_wall_theme_queue)}));
    }
    if(mode=="music111" && ticks==20)
        scrHMGameplayCheck(instance_exists(HyperCrystal)&&MusCont.song==musBoss6,"ordinary HyperCrystal retains ordinary boss music");
    if(mode=="shield111" && ticks==30) {
        scrHMGameplayLane107();
        for(var _b=0;_b<3;++_b) {
            var _spider=hm_enemies_mod_gml_EliteSpider_create(player.x+96,player.y);
            _spider.spr_idle=global.hm_module_vars[$ "mod:enemies"].EliteSpiderShield;
            _spider.image_alpha=1;_spider.image_index=8;_spider.alrm1=0;
            with(_spider) scrHMActorCallback("on_step");
            var _shield=noone;
            with(CustomObject) if((self[$ "creator"]??noone)==_spider&&name=="customshield") _shield=id;
            scrHMGameplayCheck(instance_exists(_shield),"pictured Elite Spider creates its actual shield");
            _shield.image_speed=0;
            var _shot=instance_create(_shield.x+4,_shield.y,(_b==0)?PlasmaBig:((_b==1)?PlasmaHuge:Bullet1));
            _shot.team=team_player;_shot.hitid=HitId.Player;_shot.creator=player;_shot.direction=180;_shot.speed=0;
            var _n=instance_number(Deflect);
            with(_shield) scrHMActorCallback("on_step");
            scrHMGameplayCheck(instance_number(Deflect)>_n&&_shot.direction!=180,"real spider mask actually reflects the projectile");
            scrHMGameplayCheck(_shot.team==(_b==2?_spider.team:team_player),"real shield preserves player plasma and ordinary bullet deflection policy");
            if(_b<2) {
                with(_shot) scrHMGameplayCheck(!scr_can_hit(HMGameplayTest.player,false)&&scr_can_hit(_spider,false),"reflected plasma is harmless to player and can damage enemies");
                scrHMGameplayCheck(_shot.creator==player&&_shot.hitid==HitId.Player,"plasma retains shooter and damage attribution");
                instance_destroy(_shot);
                var _children=0;
                with(projectile) if(instance_is(id,PlasmaBig)||instance_is(id,PlasmaBall)) {
                    _children++;
                    scrHMGameplayCheck(team==team_player&&!scr_can_hit(HMGameplayTest.player,false),"plasma explosion descendants retain player team");
                }
                scrHMGameplayCheck(_children==(_b==0?10:4),"real reflected plasma splits with its full payload");
            }
            with(projectile) instance_destroy(id,false);
            instance_destroy(_shield,false);instance_destroy(_spider,false);
        }
    }
    if(mode=="spider111" && ticks==20) {
        scrHMGameplayLane107();
        var _original_loop=GameCont.loops,_n=0;
        repeat(500) {
            var _spider=scrHMLoopSpider111(player.x+96,player.y);
            if(instance_exists(_spider)) {
                _n++;scrHMGameplayCheck(_spider.sprite_index==sprHM_enemies_mod_33
                    || _spider.spr_idle==sprHM_enemies_mod_33,"new loop population is the pictured Elite Spider");
                with(_spider) scrHMGameplayCheck(!place_meeting(x,y,Wall)&&place_meeting(x,y,Floor),"added spider has usable floor");
            }
        }
        scrHMGameplayCheck(_n>0&&_n<=4,"three requested areas add a bounded Elite Spider population");
        GameCont.loops=0;var _preloop=0;
        repeat(100) if(instance_exists(scrHMLoopSpider111(player.x+96,player.y))) _preloop++;
        scrHMGameplayCheck(_preloop==0,"Elite Spider addition is loop-only");
        GameCont.loops=_original_loop;
        if(GameCont.area==scrHMAreaResolve("city")) {
            var _crystals=0;
            repeat(500) if(instance_exists(scrHMLoopCrystal109(player.x+96,player.y))) _crystals++;
            scrHMGameplayCheck(_crystals==0,"pictured Big Crystal is excluded from loop city population");
        }
    }
    if(mode=="loop111" && ticks==20) {
        var _added=0,_types={};
        with(enemy) if(self[$ "hm_vanilla_loop111"]??false) {
            _added++;_types[$ object_get_name(object_index)]=true;
            scrHMGameplayCheck(hp>0,"stock loop addition is a live enemy");
        }
        // Exercise all stock city additions through the next real world tick;
        // Hardmode's pre-loop replacements must not erase the added pool.
        if(GameCont.area==scrHMAreaResolve("city")) {
            loop_keep111=[];
            var _keep=[DogGuardian,ExploGuardian,Necromancer];
            for(var _i=0;_i<array_length(_keep);++_i) {
                var _e=instance_create(player.x+80+32*_i,player.y,_keep[_i]);
                _e.hm_vanilla_loop111=true;array_push(loop_keep111,[_e,_keep[_i]]);
            }
        }
        var _source=scrHMVanillaLoopArea111(GameCont.area),_pool=scrHMVanillaLoopPool111(_source);
        scrHMGameplayCheck(GameCont.loops>0?(_added>0||array_length(_pool)==0):_added==0,"real generator applies stock loop pools only after looping");
        show_debug_message("HARDMODE LOOP111 "+json_stringify({area:GameCont.area,source:_source,loop:GameCont.loops,added:_added,types:_types}));
    }
    if(mode=="loop111"&&ticks==23&&GameCont.area==scrHMAreaResolve("city")) {
        for(var _i=0;_i<array_length(loop_keep111);++_i) {
            var _r=loop_keep111[_i];
            scrHMGameplayCheck(instance_exists(_r[0])&&_r[0].object_index==_r[1],"stock city loop enemy survives Hardmode's replacement hooks");
        }
    }
    if(mode=="venusdrop111" && ticks==20) {
        scrHMGameplayLane107();
        var _creates=[hm_enemies_mod_gml_Molefish_create,hm_enemies_mod_gml_Molesarge_create,
            hm_enemies_mod_gml_Minigunner_create,hm_enemies_mod_gml_Chick_create];
        var _area=GameCont.area;
        for(var _inside=0;_inside<2;++_inside) {
            GameCont.area=_inside?scrHMAreaResolve("venuz"):_area;
            for(var _i=0;_i<array_length(_creates);++_i) {
                var _old=instance_number(WepPickup),_dead=instance_number(Corpse);
                var _e=script_execute(scrHMScriptRef(_creates[_i]),player.x+96,player.y);
                instance_destroy(_e);
                scrHMGameplayCheck(instance_number(WepPickup)==_old+_inside,"real Venus enemy death respects location-specific weapon drop "+string(_i)+"/"+string(_inside));
                scrHMGameplayCheck(instance_number(Corpse)>=_dead+1,"drop restriction preserves the enemy's corpse and exit marker");
            }
        }
        GameCont.area=_area;
        scrHMGameplayCheck(scrHMVenusDropAllowed111(wep_revolver),"ordinary weapon drops remain allowed outside Venus");
        var _names=["secretweapong1","secretweapong2","secretweapong3","secretweapong4","secretweapong5"];
        for(var _i=0;_i<array_length(_names);++_i) scrHMGameplayCheck(!scrHMVenusDropAllowed111(_names[_i]),"all Venus-specific enemy weapons are blocked outside Venus");
    }
    if(mode=="dog111" && ticks==20) {
        scrHMGameplayLane107();
        var _boss=instance_create(player.x+160,player.y+64,ScrapBoss);
        _boss.morehp=1;_boss.intro=-2;_boss.introanimation=11;
        var _bandit=instance_create(player.x+96,player.y,Bandit);
        _bandit.alarm[0]=-1;_bandit.alarm[1]=-1;
        var _missile=instance_create(player.x+48,player.y,ScrapBossMissile);_missile.creator=_boss;
        _missile.team=team_enemy;_missile.speed=0;
        var _shot=instance_create(_bandit.x-12,_bandit.y,EnemyBullet1);
        _shot.creator=_bandit;_shot.team=team_enemy;_shot.speed=4*timescale;_shot.direction=0;
        dog_start111=_shot.x;
        dog_original111=_shot;dog_type111=_shot.object_index;
        dog_direction111=_shot.direction;dog_speed111=_shot.speed;dog_owner111=_shot.creator;
        dog_missile111=_missile;dog_bandit111=_bandit;
        scrHMGameplayCheck(!scrHMMissileShot111(_bandit,_missile),"missile hook rejects another monster's shot even at a shared position");
        scrHMGameplayCheck(scrHMMissileShot111(_boss,_missile),"missile hook still recognizes the real Big Dog owner");
    }
    if(mode=="dog111" && ticks==23) {
        scrHMGameplayCheck(instance_exists(dog_original111),"enemy shot survives passing through another enemy");
        scrHMGameplayCheck(dog_original111.object_index==dog_type111&&dog_original111.direction==dog_direction111
            &&dog_original111.speed==dog_speed111&&dog_original111.creator==dog_owner111,"real 3-5 world hooks cannot convert another monster's bullet to a bouncer");
        scrHMGameplayCheck(dog_original111.x>=dog_start111+8,"regression shot actually moves into its allied monster instead of remaining stationary");
    }
    if(mode=="throne111" && ticks==20) {
        var _anchor=scrHMThroneAnchor111(),_boss=instance_find(NothingInactive,0);
        scrHMGameplayCheck(instance_number(NothingInactive)==1,"natural throne generation creates one boss");
        scrHMGameplayCheck(_boss.x==_anchor[0]+16&&_boss.y==_anchor[1]-1568-64*min(GameCont.loops*2,4),"throne sits at its immutable authored axis and depth");
        var _axis=_boss.x,_target_y=_boss.y;
        with(_boss) {x+=96;y+=32;xstart=x;ystart=y;}
        repeat(3) scrHMThroneEntrance110();
        with(_boss) event_perform(ev_step,ev_step_normal);
        scrHMGameplayCheck(_boss.x==_axis&&_boss.y==_target_y,"native Step cannot shift the corrected throne sideways");
        with(Carpet) scrHMGameplayCheck(abs(x-_axis)<1,"throne is centered on its authored carpet");
        player.x=_axis+88;player.y=_target_y+60;
        scr_camera_set_position(_axis,_target_y,fa_center,fa_middle);
        var _row=[];
        with(Floor) if(y<=_target_y&&y+32>_target_y) array_push(_row,[x,y,object_get_name(object_index)]);
        var _left=1000000000,_right=-1000000000;
        for(var _i=0;_i<array_length(_row);++_i) {_left=min(_left,_row[_i][0]);_right=max(_right,_row[_i][0]+32);}
        scrHMGameplayCheck(abs((_left+_right)/2-_axis)<1,"throne and authored floor row share the same horizontal center after native safe-spawn");
        show_debug_message("HARDMODE THRONE111 "+json_stringify({anchor:_anchor,boss:[_boss.x,_boss.y],floor:instance_nearest(_boss.x,_boss.y,Floor),row:_row}));
    }
    if(mode=="throne111"&&ticks==50) {
        var _boss=instance_find(NothingInactive,0);
        player.x=_boss.x;player.y=_boss.y+96;player.speed=0;
        BackCont.force_snap_camera_position=true;
    }
    if(mode=="throne111"&&ticks==85) {
        var _boss=instance_find(NothingInactive,0);
        show_debug_message("HARDMODE THRONE111 VIEW "+json_stringify({boss:[_boss.x,_boss.y,_boss.depth,_boss.image_alpha,_boss.visible],
            camera:[view_xview,view_yview,view_width,view_height],player:[player.x,player.y],sprite:[sprite_get_width(_boss.sprite_index),sprite_get_xoffset(_boss.sprite_index)]}));
    }
    if(array_contains(["cave111","throne111"],mode)&&array_contains([35,90,290],ticks))
        surface_save(application_surface,game_directory+mode+"-"+string(ticks)+".png");
}

// Runs after real Player and input events on every physical frame.
function scrHMGameplayFrame111() {
    if(mode!="wheel111" || ticks<30) return;
    if(!(self[$ "wheel_started111"]??false)) {
        wheel_started111=true;wheel_phase111=0;
        scrHMGameplayLane107();UberCont.opt_keyboard=true;UberCont.opt_gamepad=false;
        player.wep=wep_revolver;player.bwep=wep_shotgun;player.can_swap=true;
    }
    switch(wheel_phase111) {
        case 0:
            scrDesktopWheelSwap(0,true,false);
            KeyCont.press_swap[0]=false; // later generic key sampling
            wheel_phase111++;break;
        case 1:
            scrHMGameplayCheck(player.wep==wep_shotgun,"notch survives a subsequent keyboard overwrite until real Player Step");
            scrHMGameplayCheck(!KeyCont.wheel_pending111[0],"successful real swap consumes pending notch");
            wheel_phase111++;break;
        case 2:
            scrHMGameplayCheck(player.wep==wep_shotgun,"next physical frame does not repeat consumed notch");
            player.can_swap=false;scrDesktopWheelSwap(0,false,true);wheel_phase111++;break;
        case 3:
            scrHMGameplayCheck(player.wep==wep_shotgun&&KeyCont.wheel_pending111[0],"transient unavailable-swap frame retains a short pending notch");
            player.can_swap=true;wheel_phase111++;break;
        case 4:
            scrHMGameplayCheck(player.wep==wep_revolver,"notch is used when next Player Step can swap");
            scrDesktopWheelSwap(0,true,false);KeyCont.wheel_until111[0]=1;KeyCont.press_swap[0]=false;
            wheel_phase111++;break;
        case 5:
            scrHMGameplayCheck(player.wep==wep_revolver&&!KeyCont.wheel_pending111[0],"expired notch is discarded");
            UberCont.want_pause=1;scrDesktopWheelSwap(0,true,false);UberCont.want_pause=0;
            scrHMGameplayCheck(!KeyCont.wheel_pending111[0],"pause transition cannot queue a delayed swap");
            global.console_active=true;scrDesktopWheelSwap(0,true,false);global.console_active=false;
            scrHMGameplayCheck(!KeyCont.wheel_pending111[0],"console scroll cannot queue weapon input");
            scrDesktopWheelSwap(0,true,false);KeyCont.press_swap[0]=true;
            with(player) event_perform(ev_step,ev_step_normal);
            with(UberCont) scrHandleInputsGeneral(0);
            scrHMGameplayCheck(!KeyCont.press_swap[0]&&!scrDesktopWheelPending111(0),"late generic sampler cannot reinsert consumed keyboard-plus-wheel action");
            wheel_phase111++;break;
        case 6:
            scrHMGameplayCheck(player.wep==wep_shotgun,"keyboard-plus-wheel changes weapon exactly once across real frames");
            wheel_phase111++;break;
    }
}

function scrHMGameplayRepairs112() {
    if(mode=="jungleentry112" || mode=="junglepending112") scrHMGameplayJungle112();
    if(mode=="motion112") scrHMGameplayMobile112();
    if(ticks==1) scrHMGameplayCheck(variable_global_exists("hm_desktop_clock112")&&global.hm_desktop_clock112,
        "Windows clock is configured at startup before Hardmode initialization");
    if(mode=="live112") {
        if(ticks==1) {
            scrHMGameplayLane107();UberCont.opt_keyboard=true;UberCont.opt_gamepad=false;
            player.can_swap=true;player.wep=wep_revolver;player.bwep=wep_shotgun;
            live_wep112=player.wep;
        }
        if(player.wep!=live_wep112) {
            live_swaps112=(self[$ "live_swaps112"]??0)+1;
            show_debug_message("WHEEL112 SWAPPED "+string(player.wep));live_wep112=player.wep;
        }
        window_set_caption("Hardmode isolated silent input probe 1.0.12 | weapon "+string(player.wep));
        if(ticks mod 3==0) {
            var _file=file_text_open_write(game_directory+"live-state112.json");
            file_text_write_string(_file,json_stringify({weapon:player.wep,ticks:ticks,
                events:self[$ "live_events112"]??0,swaps:self[$ "live_swaps112"]??0,
                allowed:scrDesktopWheelAllowed111(),can_swap:player.can_swap,
                pending:KeyCont.wheel_pending111[0],keyboard:UberCont.opt_keyboard,
                pause:UberCont.paused,console:global.console_active}));file_text_close(_file);
        }
    }
    if(mode=="water112" && ticks==30) {
        scrHMGameplayLane107();
        var _f=instance_create(16000,16000,Floor);_f.traction=2;
        var _surface=instance_create(_f.x,_f.y,CustomObject);
        _surface.name="sewagefloor";_surface.sprite_index=sprHM_areas_sewers_area_4;
        _surface.image_xscale=.8;_surface.image_yscale=.8;
        with(_surface) scrHMWaterSurface111();HMWorld.hm_water_map=undefined;
        player.x=16016;player.y=16016;player.speed=0;
        with(player) scrHMSwimPlayer105();
        scrHMGameplayCheck(player[$ "swimming"]??false,"actual interior water allows swimming");
        for(var _i=0;_i<4;++_i) {
            player.x=16016;player.y=16016;
            switch(_i) {case 0:player.x=16001;break;case 1:player.x=16031;break;case 2:player.y=16001;break;case 3:player.y=16031;break;}
            with(player) scrHMSwimPlayer105();
            scrHMGameplayCheck(!(player[$ "swimming"]??false)&&player.image_alpha==1,"feet partly supported by the bank stay dry on side "+string(_i));
        }
        _surface.sprite_index=sprHM_areas_sewers_area_3;
        player.x=16016;player.y=16007;
        with(player) scrHMSwimPlayer105();
        scrHMGameplayCheck(!player.swimming,"top bank plus foot-contact margin does not trigger swimming");
        player.y=16016;with(player) scrHMSwimPlayer105();
        scrHMGameplayCheck(player.swimming,"top-bank exclusion retains actual deep water");
        instance_destroy(_surface,false);
        with(player) scrHMSwimPlayer105();
        scrHMGameplayCheck(!player.swimming,"stale wet floor without visible water has no splash/swimming");
        instance_destroy(_f,false);
    }
    if(mode=="waterbank112" && ticks==25) {
        // Keep real generated water, surfaces and floor geometry intact.
        with(enemy) instance_destroy(id,false);
        with(projectile) instance_destroy(id,false);
        with(Portal) instance_destroy(id,false);
        bank_surface112=noone;
        with(CustomObject) if(name=="sewagefloor" && sprite_index==sprHM_areas_sewers_area_3
            && scrHMSwimSupported112(x+16,y+16) && !scrHMSwimSupported112(x+16,y+4)) {
            other.bank_surface112=id;break;
        }
        scrHMGameplayCheck(instance_exists(bank_surface112),"generated map contains a visible shoreline with dry bank and actual water");
        player.x=bank_surface112.x+16;player.y=bank_surface112.y+4;player.speed=0;
        with(player) scrHMSwimPlayer105();
        scrHMGameplayCheck(!(player[$ "swimming"]??false)&&player.image_alpha==1,"actual generated shoreline keeps player on dry bank");
        BackCont.force_snap_camera_position=true;
    }
    if(mode=="waterbank112" && ticks==35) {
        surface_save(application_surface,game_directory+"shore112-bank.png");
        player.x=bank_surface112.x+16;player.y=bank_surface112.y+16;player.speed=0;
        with(player) scrHMSwimPlayer105();
        scrHMGameplayCheck(player.swimming,"moving from generated bank to deep water starts swimming");
    }
    if(mode=="waterbank112" && ticks==45) {
        surface_save(application_surface,game_directory+"shore112-water.png");
        player.x=bank_surface112.x+16;player.y=bank_surface112.y+4;player.speed=0;
        with(player) scrHMSwimPlayer105();
        scrHMGameplayCheck(!player.swimming&&player.image_alpha==1,"return from water to the real bank restores body immediately");
    }
    if(mode=="music112" && room_ticks==25) {
        var _room=self[$ "music_room112"]??0;
        var _songs=[mus3b,mus3b,mus4,mus5,mus7];
        scrHMGameplayCheck(MusCont.song==_songs[_room]&&audio_is_playing(_songs[_room]),"real room transition selects expected area music "+string(_room));
        if(_room>=2) scrHMGameplayCheck(!audio_is_playing(mus3b),"junkyard track is stopped after leaving its area");
        music_room112=_room+1;
        if(_room<4) {
            var _areas=["junkyard","caves","city","palace"];
            var _subs=[5,1,1,1];
            scrHMGameplayCheck(scrHMConsoleGoto(_areas[_room],_subs[_room],0),"room lifecycle accepts next music destination");
        }
    }
    if(mode=="caveextra112" && ticks>=10 && !(self[$ "cave_started112"]??false)
        && !instance_exists(HMWorld.hm_portrait_active) && !(player[$ "hm_portrait_frozen"]??false)) {
        cave_started112=true;cave_start112=ticks;
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("cavesinv") && !instance_exists(HyperCrystal),
            "non-final cursed room retains its identity before extra-boss regression");
        scrHMGameplayLane107();cave_extras112=[];
        var _kinds=["crystal","cursedcrystal"];
        for(var _i=0;_i<array_length(_kinds);++_i) {
            var _extra=hm_arkintide_mod_gml_hm_extra_spawn(_kinds[_i],14256+_i*128,14192);
            scrHMGameplayCheck(instance_exists(_extra) && _extra.object_index==CustomEnemy
                && (_extra[$ "hm_extra"]??false) && _extra.hp>0,
                "real extra HyperCrystal constructor leaves a living custom actor: "+_kinds[_i]);
            array_push(cave_extras112,_extra);
            // Exercise a stale binding as well as the production scheduling guard.
            with(_extra) scrHMBindEndStep(hm_maincode_mod_gml_CHCoutro,1,x,y);
        }
    }
    if(mode=="caveextra112" && (self[$ "cave_started112"]??false) && ticks>=cave_start112+5
        && !(self[$ "cave_killed112"]??false)) {
        // Constructors may trigger a natural presentation after the initial
        // wait. Deliver the real combat Step only once its actors can step.
        var _ready=HMWorld.logic_tick && !lockstep_stop && !UberCont.paused
            && !instance_exists(HMWorld.hm_portrait_active);
        for(var _i=0;_i<array_length(cave_extras112);++_i) {
            var _actor=cave_extras112[_i];
            if(instance_exists(_actor) && ((_actor[$ "hm_portrait_frozen"]??false)
                || (_actor[$ "frozen"]??false))) _ready=false;
        }
        if(_ready) {
            for(var _i=0;_i<array_length(cave_extras112);++_i)
                scrHMGameplayCheck(instance_exists(cave_extras112[_i]) && cave_extras112[_i].hp>0,
                    "outro callback does not confuse a living converted extra with a dead stage boss");
            scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("cavesinv")
                && !(variable_instance_get(GameCont,"hm_cave_cleansed")??false),
                "living ordinary and cursed extra crystals do not cleanse the room");
            cave_killed112=true;cave_kill112=ticks;
            for(var _i=0;_i<array_length(cave_extras112);++_i)
                with(cave_extras112[_i]) {hp=0;event_perform(ev_step,ev_step_normal);}
        }
    }
    if(mode=="caveextra112" && (self[$ "cave_killed112"]??false) && ticks==cave_kill112+5) {
        for(var _i=0;_i<array_length(cave_extras112);++_i)
            scrHMGameplayCheck(!instance_exists(cave_extras112[_i]),"extra crystal completes actual combat death");
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("cavesinv")
            && !(variable_instance_get(GameCont,"hm_cave_cleansed")??false),
            "dead extra crystals do not cleanse a room without the real stage boss");
        cave_done112=true;
    }
    if(mode=="caveextra112" && ticks>=goal_ticks)
        scrHMGameplayCheck(self[$ "cave_done112"]??false,"extra-boss regression really executes after any natural portrait and completes");
    if(mode=="cave112" && ticks==30) {
        var _boss=instance_find(HyperCrystal,0);
        scrHMGameplayCheck(instance_exists(_boss),"real cursed-cave boss generated");
        cave_shapes112=[];
        with(Wall) array_push(other.cave_shapes112,[id,image_xscale,image_yscale]);
        var _ground=instance_nearest(_boss.x,_boss.y,Floor);
        player.x=_ground.x+16;player.y=_ground.y+16;
        BackCont.force_snap_camera_position=true;
        with(_boss) {hp=0;event_perform(ev_step,ev_step_normal);}
    }
    if(mode=="cave112" && ticks==45) {
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("caves"),"native boss death restores cave identity");
        var _bad=0,_n=0;
        with(Wall) {_n++;if(sprite_index!=sprWall4Bot||topspr!=sprWall4Top||outspr!=sprWall4Out) _bad++;}
        with(TopSmall) {if(sprite_index!=sprWall4Trans) _bad++;}
        scrHMGameplayCheck(_n>0&&_bad==0,"wall face, roof, exterior and transition commit normal cave palette immediately");
        for(var _i=0;_i<array_length(cave_shapes112);++_i) {
            var _r=cave_shapes112[_i];
            scrHMGameplayCheck(instance_exists(_r[0])&&_r[0].image_xscale==_r[1]&&_r[0].image_yscale==_r[2],"palette conversion keeps collision geometry");
        }
    }
    if(mode=="cave112"&&ticks==60&&surface_exists(application_surface))
        surface_save(application_surface,game_directory+"cave112-restored.png");
}

// Actual Custom* event scheduling and draw transforms, with unchanged 30Hz AI.
function scrHMMotionManual112() {x+=2;motion_steps112++;}
function scrHMMotionBegin112() {motion_begins112++;}
function scrHMMotionEnd112() {motion_ends112++;}
function scrHMMotionDraw112() {
    var _matrix=matrix_get(matrix_world),_shown=x+_matrix[12];
    if(motion_draws112>0) {
        var _delta=abs(_shown-motion_shown112);
        if(_delta>.01) motion_moves112++;
        motion_max112=max(motion_max112,_delta);
    }
    motion_shown112=_shown;motion_draws112++;
    draw_sprite(sprite_index,0,x,y);
}
function scrHMGameplayMobileFrame112() {
    if(mode!="motion112" || !variable_instance_exists(id,"motion_actors112")) return;
    if(ticks>=90) return;
    for(var _i=0;_i<array_length(motion_actors112);++_i) {
        var _actor=motion_actors112[_i];
        with(_actor) {
            // Calling the same draw wrapper cannot change simulation state
            // or leak its matrix into the next unrelated object's drawing.
            var _x=x,_y=y,_xp=xprevious,_yp=yprevious;
            var _matrix=matrix_get(matrix_world),_offset=scrHMVisualOffset111();
            scrHMGameplayCheck(x==_x&&y==_y&&xprevious==_xp&&yprevious==_yp,
                "presentation query leaves movement and collision coordinates unchanged");
            scrHMGameplayCheck(abs(_offset[0])<=1&&_offset[1]==0,
                "manual presentation shift is bounded to half of a normal logic step");
        }
    }
}
function scrHMGameplayMobile112() {
    if(ticks==20) {
        scrHMGameplayLane107();motion_actors112=[];
        var _types=[CustomObject,CustomEnemy,CustomProjectile];
        for(var _i=0;_i<array_length(_types);++_i) {
            var _actor=instance_create(20000,20000+64*_i,_types[_i]);
            with(_actor) {
                name="motionfixture112";hp=100000;can_die=false;
                sprite_index=sprBanditIdle;spr_idle=sprBanditIdle;mask_index=mskNone;
                image_alpha=1;image_speed=0;speed=0;right=1;
                motion_start112=x;motion_steps112=0;motion_begins112=0;motion_ends112=0;
                motion_draws112=0;motion_moves112=0;motion_shown112=x;motion_max112=0;
                on_step=scrHMMotionManual112;on_begin_step=scrHMMotionBegin112;
                on_end_step=scrHMMotionEnd112;on_draw=scrHMMotionDraw112;
            }
            array_push(motion_actors112,_actor);
        }
    }
    if(ticks==30) {
        var _actor=motion_actors112[0];
        with(_actor) {
            var _x=x,_xp=xprevious,_h=hspeed,_v=vspeed,_matrix=matrix_get(matrix_world);
            xprevious=x-2;hspeed=0;vspeed=0;
            var _offset=scrHMVisualOffset111();
            scrHMGameplayCheck(abs(_offset[0]+2*(1-timescale))<.001,
                "normal manual step is evenly presented at either selected frame rate");
            var _binding=instance_create(x,y,HMBinding);
            _binding.hm_draw=true;_binding.creator=id;_binding.hm_menu_overlay=true;
            _binding.hm_refresh_tick=HMWorld.logic_serial;
            _binding.hm_code=scrHMScriptRef(hm_enemies_mod_gml_bigcrystaltopdraw);
            with(_binding) {
                var _bound=scrHMBindingOffset112();
                scrHMGameplayCheck(_bound[0]==_offset[0]&&_bound[1]==_offset[1],
                    "separate crystal-top renderer follows its custom actor's displacement");
                event_perform(ev_draw,0);
                scrHMGameplayCheck(matrix_get(matrix_world)[12]==_matrix[12],
                    "actual bound draw event restores the world matrix");
                hm_code=scrHMScriptRef(hm_maincode_mod_gml_sewerboi);
                var _wet=scrHMBindingOffset112();
                scrHMGameplayCheck(_wet[0]==_offset[0],"cropped swimming renderer shares its actor transform");
                hm_code=scrHMScriptRef(hm_maincode_mod_gml_PortalShrink);
                var _portal=scrHMBindingOffset112();
                scrHMGameplayCheck(_portal[0]==0&&_portal[1]==0,"portal overlays keep their own presentation");
                instance_destroy(id,false);
            }
            // Native hspeed is already integrated each physical frame.
            hspeed=2;
            scrHMGameplayCheck(scrHMVisualOffset111()[0]==0,"native velocity does not receive a second interpolation");
            hspeed=0;xprevious=x-40;
            scrHMGameplayCheck(scrHMVisualOffset111()[0]==0,"teleports are not interpolated through walls");
            xprevious=x-2;var _paused=UberCont.paused;UberCont.paused=true;
            scrHMGameplayCheck(scrHMVisualOffset111()[0]==0,"pause freezes presentation offset");
            UberCont.paused=_paused;hm_portrait_frozen=true;
            scrHMGameplayCheck(scrHMVisualOffset111()[0]==0,"portrait freeze keeps the actor still");
            hm_portrait_frozen=false;x=_x;xprevious=_xp;hspeed=_h;vspeed=_v;
            scrHMGameplayCheck(matrix_get(matrix_world)[12]==_matrix[12],"presentation probes restore the caller's matrix");
        }
    }
    if(ticks==90) {
        var _rows=[];
        for(var _i=0;_i<array_length(motion_actors112);++_i) with(motion_actors112[_i]) {
            scrHMGameplayCheck(abs(x-motion_start112-2*motion_steps112)<.001,
                "manual movement distance still matches exactly one 30Hz callback");
            scrHMGameplayCheck(motion_steps112>=68&&motion_steps112<=71,
                "Custom event logic does not run twice at 60 FPS");
            scrHMGameplayCheck(abs(motion_begins112-motion_steps112)<=1&&abs(motion_ends112-motion_steps112)<=1,
                "begin and end callbacks retain the same logic cadence");
            scrHMGameplayCheck(motion_moves112>=motion_draws112-2,
                "custom object's presented position changes every rendered frame");
            scrHMGameplayCheck(motion_max112<=60/other.rate+.01,
                "custom object, enemy and projectile have evenly divided manual displacement");
            array_push(_rows,{type:object_get_name(object_index),steps:motion_steps112,
                draws:motion_draws112,moves:motion_moves112,maximum_delta:motion_max112});
        }
        show_debug_message("HARDMODE MOBILE MOTION112 "+json_stringify({rate:rate,actors:_rows}));
    }
}
















// Synchronization tests 1.1.0
// Targeted integration tests for native content on the mobile host.
function scrHMGameplaySync1100() {
    if(ticks==15) {
        scrHMGameplayCheck(PLAYER_LEVEL_MAX==11,"player boost increases level cap exactly once");
        scrHMContentBegin1100();
        scrHMGameplayCheck(PLAYER_LEVEL_MAX==11,"repeated initialization does not stack cap");
        scrHMGameplayCheck(!scrHMContentExists1100("mod","grillskills","draw_gui"),"mobile retains its built-in mutation selector");
        scrHMGameplayCheck(scrHMContentExists1100("mod","arkintide","hm_extra_spawn"),"native helper registry is available");
        scrHMGameplayCheck(scrHMContentExists1100("mod","maincode","venus_request_retry"),"new callbacks are registered");
    }
    if(mode=="syncpolicy" && ticks==20) {
        scrHMGameplayLane107();
        var _types=[Raven,SnowBot,DogGuardian,FastRat,LaserCrystal,LightningCrystal,InvLaserCrystal];
        var _base=[5,5,20,0,20,20,20],_before=[1,1,10,0,6,6,6];
        for(var _i=0;_i<array_length(_types);++_i) {
            var _e=instance_create(14300,14120,_types[_i]);
            _e.raddrop=_base[_i];
            with(_e) {
                scrHMRadiationSync(true);
                scrHMGameplayCheck(raddrop==_before[_i],"pre-cap native radiation policy "+object_get_name(object_index));
                raddrop+=3;scrHMRadiationSync(true);
                scrHMGameplayCheck(raddrop==_before[_i]+3,"repeat sync retains absorbed radiation");
                scrHMRadiationSync(false);
                scrHMGameplayCheck(raddrop==_base[_i]+3+(_i==3?4:0),"maximum restores original drop and preserves absorption");
            }
            instance_destroy(_e,false);
        }
        scrHMGameplayCheck(player.hm_hp_bonus==2,"boost applies the two HP bonus to a real player");
        var _maxhp=player.max_hp;
        with(player) repeat(3) hm_arkintide_mod_gml_hm_health_bonus();
        scrHMGameplayCheck(player.max_hp==_maxhp,"repeated progression does not stack HP");
        scrHMModSet("mod","options","playerboost","0");hm_arkintide_mod_gml_hm_progression_start();
        scrHMGameplayCheck(PLAYER_LEVEL_MAX==10,"disabled boost restores the ordinary cap for a new run");
        scrHMModSet("mod","options","playerboost","1");hm_arkintide_mod_gml_hm_progression_start();
        scrHMGameplayCheck(PLAYER_LEVEL_MAX==11,"re-enabling boost adds exactly one level");
        var _frog=instance_create(14300,14120,EnemyBullet1);_frog.hitid=HitId.SuperFrog;
        with(_frog) scrHMGameplayCheck(!hm_arkintide_mod_gml_hm_bullet_maggot_allowed(),"poison frog bullets cannot create rad maggots");
        instance_destroy(_frog,false);
    }
    if(string_pos("syncextra-",mode)==1 && ticks==20) {
        scrHMGameplayLane107();
        sync_kind1100=string_delete(mode,1,10);
        sync_shots1100=0;sync_start1100=[14256,14192];
        sync_actor1100=hm_arkintide_mod_gml_hm_extra_spawn(sync_kind1100,14256,14192);
        scrHMGameplayCheck(instance_exists(sync_actor1100),"extra boss spawns: "+sync_kind1100);
        scrHMGameplayCheck(sync_actor1100[$ "hm_extra"]==1,"extra boss has native policy marker");
        scrHMGameplayCheck(sync_actor1100.hp==sync_actor1100.max_hp,"extra boss begins alive at scaled maximum");
        scrHMGameplayCheck(!sync_actor1100.boss,"extra boss does not replace the stage boss");
    }
    if(string_pos("syncextra-",mode)==1 && ticks>20 && ticks<goal_ticks-35) {
        scrHMGameplayCheck(instance_exists(sync_actor1100),"extra boss survives active AI and its own attacks");
        // Turtles attack only in melee range; give their actual AI a target.
        if(sync_kind1100=="turtle") {player.x=sync_actor1100.x+36;player.y=sync_actor1100.y;player.speed=0;}
        sync_shots1100=max(sync_shots1100,instance_number(projectile)+instance_number(EnemySlash)+instance_number(Shank));
        if(ticks==goal_ticks-36) {
            show_debug_message("SYNC EXTRA OBSERVATION "+json_stringify({kind:sync_kind1100,shots:sync_shots1100,x:sync_actor1100.x,y:sync_actor1100.y,hp:sync_actor1100.hp}));
            if(sync_kind1100!="rat") scrHMGameplayCheck(sync_shots1100>0,"extra boss executes attacks");
        }
    }
    if(string_pos("syncextra-",mode)==1 && ticks==goal_ticks-34) {
        // Count this death's supplies before automatic pickup can collect them.
        with(AmmoPickup) instance_destroy(id,false);
        with(HPPickup) instance_destroy(id,false);
        player.x=14480;player.y=14340;player.speed=0;
        sync_drops1100=instance_number(AmmoPickup)+instance_number(HPPickup);
        with(player) for(var _i=0;_i<Ammo.NUM_AMMO_TYPES;++_i) ammo[_i]=0;
        with(sync_actor1100) {raddrop=10;hp=0;}
    }
    if(string_pos("syncextra-",mode)==1 && ticks==goal_ticks-30) {
        scrHMGameplayCheck(!instance_exists(sync_actor1100),"extra boss completes real death");
        scrHMGameplayCheck(instance_number(AmmoPickup)+instance_number(HPPickup)>sync_drops1100,"extra boss drops supplies");
        if(sync_kind1100=="tech") {
            var _corpse=noone;with(Corpse) if(sprite_index==sprTechnoMancerDead) _corpse=id;
            scrHMGameplayCheck(instance_exists(_corpse)&&_corpse.hm_no_revive109,"extra Technomancer corpse cannot be revived");
        }
    }
    if(mode=="syncsettings" && ticks==30) {
        scrHMGameplaySave();
        scrHMGameplayCheck(PLAYER_LEVEL_MAX==11 && player.hm_hp_bonus==2,"disk continue preserves cap and HP bonus marker");
        scrHMGameplayCheck(scrHMModGet("mod","options","bossbars")=="1","bossbars survive settings serialization");
    }
    if(mode=="syncthrone" && ticks==30) {
        scrHMGameplayCheck(instance_number(NothingInactive)==1,"double hall creates exactly one initial throne");
        var _left=1000000000,_right=-1000000000,_top=1000000000,_bottom=-1000000000;
        with(Floor) {_left=min(_left,x);_right=max(_right,x+32);_top=min(_top,y);_bottom=max(_bottom,y+32);}
        var _axis=(_left+_right)/2,_boss=instance_find(NothingInactive,0);
        var _generators=[];with(BigGenerator) array_push(_generators,[x,y]);
        show_debug_message("SYNC THRONE GEOMETRY "+json_stringify({left:_left,right:_right,top:_top,bottom:_bottom,player:[player.x,player.y],boss:[_boss.x,_boss.y],generators:_generators}));
        scrHMGameplayCheck(abs(player.x-_axis)<1 && abs(_boss.x-_axis)<1,"player and throne share actual hall centerline");
        scrHMGameplayCheck(player.y>_bottom-80 && _boss.y<_top+256,"player is at hall bottom and boss at top with its full collision footprint");
        scrHMGameplayCheck(_bottom-_top>1000,"hall has doubled authored length");
        var _bad=0;with(BigGenerator) if(y>(_top+_bottom)/2) _bad++;
        scrHMGameplayCheck(!_bad && instance_number(BigGenerator)>=4,"complete generator annexes remain on the throne side");
        with(player) scrHMGameplayCheck(!place_meeting(x,y,Wall),"player spawn is unobstructed");
        with(_boss) scrHMGameplayCheck(!place_meeting(x,y,Wall),"throne spawn is unobstructed");
    }
    if(mode=="syncportal" && ticks==20) {
        scrHMGameplayLane107();
        var _portal=instance_create(player.x+100,player.y,Portal);_portal.type=2;_portal.close=true;
        scrHMPortalStyle1100(_portal);instance_destroy(_portal,false);
        var _spiral=instance_create(0,0,SpiralCont);
        scrHMGameplayCheck(_spiral.type==SpiralType.IDPD,"police transition uses IDPD type before prewarm");
        var _wrong=0;with(Spiral) if(sprite_index!=sprSpiralIDPD&&sprite_index!=sprSpiralIDPD2) _wrong++;
        scrHMGameplayCheck(instance_number(Spiral)>0 && !_wrong,"all prewarmed rings are blue IDPD from the first frame");
    }
    if(mode=="syncwarning" && ticks==20) {
        scrHMGameplayLane107();
        with(WantVan) instance_destroy(id,false);with(WantPopo) instance_destroy(id,false);
        with(VanSpawn) instance_destroy(id,false);with(Van) instance_destroy(id,false);
        with(IDPDSpawn) instance_destroy(id,false);
        sync_gate1100=hm_arkintide_mod_gml_hm_spawn_warning(player.x+160,player.y,1,180);
        scrHMGameplayCheck(instance_exists(sync_gate1100),"robot warning uses an independent portal controller");
        sync_tank_tick1100=-1;sync_van_tick1100=-1;sync_charge_frames1100=[];sync_fx1100=0;
    }
    if(mode=="syncwarning" && ticks>20 && ticks<160) {
        sync_fx1100=max(sync_fx1100,instance_number(IDPDPortalCharge));
        if(instance_exists(sync_gate1100) && sync_gate1100.hm_phase==1) {
            var _frame=floor((45-sync_gate1100.hm_wait)/2.5) mod sprite_get_number(sprVanPortalStart);
            if(!array_contains(sync_charge_frames1100,_frame)) array_push(sync_charge_frames1100,_frame);
        }
        var _tanks=0;with(CustomEnemy) if(name=="IDPDTank") _tanks++;
        if(_tanks>0 && sync_tank_tick1100<0) sync_tank_tick1100=ticks;
        if(instance_exists(Van) && sync_van_tick1100<0) {
            sync_van_tick1100=ticks;
            // Stop this comparison vehicle before its independent parked-van
            // AI legitimately requests another robot arrival.
            with(Van) instance_destroy(id,false);
            with(CustomObject) if(name=="3dvan") {if(instance_exists(baby)) instance_destroy(baby,false);instance_destroy(id,false);}
        }
        scrHMGameplayCheck(_tanks<=1,"one robot gate never duplicates its robot");
    }
    if(mode=="syncwarning" && ticks==160) {
        show_debug_message("SYNC WARNING "+json_stringify({tank:sync_tank_tick1100,van:sync_van_tick1100,charge_frames:sync_charge_frames1100,particles:sync_fx1100}));
        var _emission=sprite_get_number(sprVanPortalStart)*2.5+45+12;
        scrHMGameplayCheck(abs(sync_tank_tick1100-20-_emission)<=2,"robot emerges twelve logical ticks into the native portal close animation");
        scrHMGameplayCheck(array_length(sync_charge_frames1100)>1 && sync_fx1100>0,"warning charge actually animates and emits particles");
        scrHMGameplayCheck(!instance_exists(sync_gate1100) && instance_number(VanSpawn)==0,"finished gates leave no recurring vehicle portals");
    }
    if(mode=="syncwater" && ticks==20) {
        scrHMGameplayLane107();var _walls=instance_number(Wall),_wet=0;
        scrHMGameplayCheck(hm_arkintide_mod_gml_hm_extra_water_prepare(14256,14192),"a fitting sewer pool is created on real complete floor tiles");
        with(Floor) if(self[$ "hm_rat_water_pool"]??false) {
            _wet++;scrHMGameplayCheck(instance_exists(hm_water_surface)&&hm_water_surface==hm_water_surface111,"forced pool uses both native and mobile water links");
        }
        scrHMGameplayCheck(_wet>0 && instance_number(Wall)==_walls,"pool creates visible water without deleting terrain");
        sync_rat1100=hm_arkintide_mod_gml_hm_extra_spawn("rat",14256,14192);
        scrHMGameplayCheck(instance_exists(sync_rat1100)&&sync_rat1100.team!=team_player,"rat spawns in its prepared mask-fitting pool");
    }
    if(mode=="syncwater" && ticks==60) {
        scrHMGameplayCheck(sync_rat1100.swimming && sync_rat1100.image_alpha==0,"actual sewer simulation submerges the rat with its dedicated renderer");
        var _hp=sync_rat1100.hp;scr_hit(sync_rat1100,1,HitId.Player);
        scrHMGameplayCheck(sync_rat1100.hp<_hp,"sewer rat is damageable outside Venus");
        var _tentacles=0;with(CustomEnemy) if(string_pos("tentacle",string_lower(name))>0) _tentacles++;
        scrHMGameplayCheck(!_tentacles,"off-world rat never creates tentacles");
    }
    if(mode=="syncgungod" && ticks==20) {
        scrHMGameplayLane107();
        sync_gungod1100=hm_bosses_gungod_mod_gml_GunGod_create(14256,14192);
        scrHMGameplayCheck(instance_exists(sync_gungod1100)&&sync_gungod1100.hp==15000,"off-world Gun God begins alive");
        scrHMGameplayCheck(!sync_gungod1100.canfly,"off-world Gun God cannot pass through walls");
    }
    if(mode=="syncgungod" && ticks==180) {
        scrHMGameplayCheck(instance_exists(sync_gungod1100)&&sync_gungod1100.hp==15000,"Gun God survives its own attacks");
        scr_hit(sync_gungod1100,1000,HitId.Player);
    }
    if(mode=="syncgungod" && ticks==400) {
        var _phase=noone;with(CustomEnemy) if(name=="hm_yv_phase") _phase=id;
        scrHMGameplayCheck(instance_exists(_phase),"loop-three final boss replaces phase two with YV");
        scrHMGameplayCheck(_phase.hp>0 && !_phase.canfly,"YV phase is alive and respects terrain outside Venus");
        sync_phase1100=_phase;
    }
    if(mode=="syncgungod" && ticks==520) with(sync_phase1100) hp=0;
    if(mode=="syncgungod" && ticks==560) scrHMGameplayCheck(!instance_exists(sync_phase1100),"YV phase completes death and loot");
}

function scrHMGameplayJungle112() {
    if(ticks>=20 && !(self[$ "jungle_started112"]??false)
        && !instance_exists(HMWorld.hm_portrait_active) && !(player[$ "hm_portrait_frozen"]??false)) {
        jungle_started112=true;jungle_start112=ticks;
        jungle_flower112=noone;
        with(CustomHitme) if(name=="   feed") {other.jungle_flower112=id;break;}
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("caves") && GameCont.subarea==3
            && instance_exists(jungle_flower112),"natural 4-3 contains its actual Jungle entrance");
        scrHMGameplayIsolate103();
        with(WantPopo) instance_destroy(id,false);
        with(WantVan) instance_destroy(id,false);
        GameCont.skillpoints=(mode=="junglepending112")?1:0;
        jungle_points112=GameCont.skillpoints;
        jungle_ultra112=GameCont.ultrapoints;
        jungle_l2_points112=variable_instance_get(GameCont,"hm_l2_ultra_points1103")??0;
        scrHMSetSkill(18,1);
        player.x=jungle_flower112.x;player.y=jungle_flower112.y;player.speed=0;
        KeyCont.press_pick[player.index]=true;
        repeat(4) with(jungle_flower112) with(id) scrHMActorCallback("on_step");
        KeyCont.press_pick[player.index]=false;
        scrHMGameplayCheck(jungle_flower112.fed==4,"four actual interactions feed the real entrance");
        jungle_phase112=1;
    }
    if((self[$ "jungle_phase112"]??0)==1 && ticks>=jungle_start112+8
        && instance_exists(jungle_flower112) && jungle_flower112.driver!=-1
        && instance_exists(jungle_flower112.driver)) {
        // Keep all authored callbacks and waits; shorten only the travel distance.
        jungle_flower112.zmax=jungle_flower112.y+1;
        jungle_phase112=2;
    }
    if((self[$ "jungle_phase112"]??0)==2 && GameCont.area==scrHMAreaResolve("jungleboogie")) {
        scrHMGameplayCheck(GameCont.skillpoints==jungle_points112,
            "the real entrance neither grants a mutation nor clears an existing pending point");
        scrHMGameplayCheck(scrHMGetSkill(18)==0,"the original Last Wish cleanup still runs");
        scrHMGameplayCheck(GameCont.ultrapoints==jungle_ultra112
            && (variable_instance_get(GameCont,"hm_l2_ultra_points1103")??0)==jungle_l2_points112,
            "Jungle entry leaves native and Loop2 Ultra accounting unchanged");
        if(mode=="junglepending112") {
            jungle_phase112=4;goal_ticks=ticks;
        } else {
            var _entrance=noone;
            with(Portal) if(nompportal) {_entrance=id;break;}
            scrHMGameplayCheck(instance_exists(_entrance),"the real Flower callback creates its committed Portal");
            jungle_rooms112=route_rooms;jungle_phase112=3;
            GameCont.can_advance_stage=true;
            with(_entrance) event_perform_object(Portal,ev_alarm,1);
        }
    }
    if((self[$ "jungle_phase112"]??0)==3 && route_rooms>jungle_rooms112) {
        scrHMGameplayCheck(GameCont.area==scrHMAreaResolve("jungle") && GameCont.subarea==1,
            "the actual entrance Portal and room lifecycle arrive in Jungle 1");
        scrHMGameplayCheck(GameCont.skillpoints==0 && !instance_exists(LevCont)
            && !instance_exists(SkillIcon),"zero pending points do not open a free mutation selection on arrival");
        jungle_phase112=4;goal_ticks=ticks;
    }
    if(ticks>=goal_ticks) scrHMGameplayCheck((self[$ "jungle_phase112"]??0)==4,
        "the requested Jungle entrance regression completes before its deadline");
}

// Execute real joystick and collision resources in the private host Runner.
function scrHMGameplayControl1108() {
    if (mode != "controls118" || ticks != 20) return;
    scrHMGameplayCheck(scrHMTouchStrength1108(3.5,32)==0 && scrHMTouchStrength1108(0,32)==0,
        "radial dead zone suppresses touch jitter");
    scrHMGameplayCheck(abs(scrHMTouchStrength1108(17.92,32)-.5)<.0001
        && scrHMTouchStrength1108(80,32)==1, "touch response uses the whole analog range");
    scrHMGameplayCheck(scrHMTouchMoveStrength1117(.5,true)==.5
        && scrHMTouchMoveStrength1117(.5,false)==1,
        "precise-move option scales speed only when enabled and retains 360-degree steering strength");

    var _saved = [UberCont.opt_keyboard, UberCont.opt_gamepad];
    UberCont.opt_keyboard=false; UberCont.opt_gamepad=false;
    var _joystick=instance_find(JoystickMove,0), _created=!instance_exists(_joystick);
    if (_created) _joystick=instance_create(0,0,JoystickMove);
    var _slot=global.index;
    KeyCont.moving[_slot]=1;
    KeyCont.hold_east[_slot]=true;
    KeyCont.hold_west[_slot]=true;
    KeyCont.hold_sout[_slot]=true;
    KeyCont.hold_nort[_slot]=true;
    _joystick.index=4;
    with (_joystick) event_user(0);
    scrHMGameplayCheck(_joystick.index==-1 && KeyCont.moving[_slot]==0
        && !KeyCont.hold_east[_slot] && !KeyCont.hold_west[_slot]
        && !KeyCont.hold_sout[_slot] && !KeyCont.hold_nort[_slot],"lost contact clears the real movement joystick");
    if (_created) instance_destroy(_joystick,false);
    UberCont.opt_keyboard=_saved[0]; UberCont.opt_gamepad=_saved[1];

    with (player) {
        var _before=[x,y,hspeed,vspeed,friction];
        hspeed=0; vspeed=0; friction=0;
        scrHMTouchSteer1108(3,9,.5,24);
        scrHMGameplayCheck(abs(speed-1.5)<.001 && abs(angle_difference(direction,24))<.001,
            "touch player steers at partial speed between digital sectors");
        scrHMTouchSteer1108(3,9,.5,204);
        scrHMGameplayCheck(abs(speed-1.5)<.001 && abs(angle_difference(direction,204))<.001,
            "touch player can reverse the analog vector");
        hspeed=0; vspeed=0; friction=0;
        scrHMTouchSteer1108(3,9,scrHMTouchMoveStrength1117(.5,false),204);
        scrHMGameplayCheck(abs(speed-3)<.001 && abs(angle_difference(direction,204))<.001,
            "disabled precise move keeps analog direction and uses full movement speed");
        hspeed=8; vspeed=0;
        scrHMTouchSteer1108(3,9,.5,204);
        scrHMGameplayCheck(hspeed==8 && vspeed==0,"analog input preserves high external impulses");

        x=88000; y=88000;
        var _left=x-100, _top=y-100, _right=x+120, _bottom=y+100;
        var _near=instance_create(x+52,y,Bandit);
        var _far=instance_create(x+88,y+40,Bandit);
        var _outside=instance_create(x,y+24,Bandit);
        var _friendly=instance_create(x+28,y,Bandit);
        var _hidden=instance_create(x+22,y,Bandit);
        _friendly.team=team; _hidden.image_alpha=0;
        scrHMGameplayCheck(scrHMTouchAimPick1108(0,_left,_top,_right,_bottom)==_near,
            "assist picks the nearest visible live hostile in the cone");
        var _wall=instance_create(x+29,y-10,Wall);
        scrHMGameplayCheck(!scrTargetIsVisible(_near) && scrTargetIsVisible(_far),"aim wall fixture blocks exactly one lane");
        scrHMGameplayCheck(scrHMTouchAimPick1108(0,_left,_top,_right,_bottom)==_far,
            "touch assist skips a nearer hostile behind a wall");
        _far.hp=0;
        scrHMGameplayCheck(scrHMTouchAimPick1108(0,_left,_top,_right,_bottom)==noone,
            "touch assist excludes dead, hidden, friendly and out-of-cone targets");
        var _actors=[_near,_far,_outside,_friendly,_hidden,_wall];
        for (var _i=0;_i<array_length(_actors);++_i) instance_destroy(_actors[_i],false);
        x=_before[0]; y=_before[1]; hspeed=_before[2]; vspeed=_before[3]; friction=_before[4];
    }

    var _budget={limited:false,hot:0,cool:0,probe:false,rate:60};
    repeat(9) _budget=scrHMClockBudget1117(_budget,60,42,.1,true,true);
    scrHMGameplayCheck(_budget.limited && _budget.retry==5,"first automatic low-rate fallback retains the five-second probe");
    repeat(51) _budget=scrHMClockBudget1117(_budget,60,30,.1,true,true);
    scrHMGameplayCheck(!_budget.limited && _budget.probe,"first recovery probe resumes 60 callbacks");
    repeat(9) _budget=scrHMClockBudget1117(_budget,60,42,.1,true,true);
    scrHMGameplayCheck(_budget.limited && _budget.retry==10,"failed probe backs off instead of hitching every five seconds");
    repeat(65) _budget=scrHMClockBudget1117(_budget,60,30,.1,true,true);
    scrHMGameplayCheck(_budget.limited,"repeated overload keeps the stable low rate between probes");
    repeat(60) _budget=scrHMClockBudget1117(_budget,60,60,.1,true,true);
    scrHMGameplayCheck(!_budget.limited && !_budget.probe && _budget.retry==5,
        "a healthy 60 Hz recovery clears the backoff");
}

function scrHMB121Checks() {
    if(mode=="b121guns28") {scrHMCheckWeapons28();return;}
    if(mode=="b121swing") {
        if(ticks==1) scrHMGameplayLane107();
        if(ticks==5) {
            var _melees=0;
            for (var _n=1;_n<=maxwep;++_n) {
                if(!scrHMIGotGunzWeapon121(_n) || !scr_weapon_is_melee(_n)) continue;
                _melees++;
                with(player) {
                    wep=_n;wepangle=120;gunangle=0;infammo=true;
                    scrFire(wep,false);
                    scrHMGameplayCheck(wepangle==-120,"mod melee swings forward: "+string(_n));
                    scrFire(wep,false);
                    scrHMGameplayCheck(wepangle==120,"mod melee swings back: "+string(_n));
                    wep=wep_revolver;wepangle=0;bwep=_n;bwepangle=0;
                    scrSwapWeps(false);scrFire(wep,false);scrSwapWeps(false);
                    scrHMGameplayCheck(wepangle==0 && abs(bwepangle)==120,"offhand swing from zero: "+string(_n));
                    speed=0;
                }
            }
            scrHMGameplayCheck(_melees==8,"all eight melee weapons exercised");
            with(player) {
                wep=wep_wrench;wepangle=120;scrFire(wep,false);
                scrHMGameplayCheck(wepangle==-120,"stock wrench keeps one swing");
                wep=wep_revolver;wepangle=0;bwep=wep_none;speed=0;
            }
        }
        if(ticks==15) {
            with(Lightning) instance_destroy(id,false);
            with(player) {
                wep=global.hm_weapon_ids[$ "golden lightning pistol"];
                infammo=false;ammo[Ammo.Energy]=2;gunangle=0;accuracy=0;reload=0;can_shoot=true;
                var _pressed=KeyCont.press_fire[index];
                KeyCont.press_fire[index]=true;
                scrPlayerFiring();
                KeyCont.press_fire[index]=_pressed;
                scrHMGameplayCheck(ammo[Ammo.Energy]==1 && reload==11,"gold lightning pistol fires through player input");
            }
            var _far=0, _slice=noone, _owned=0;
            with(Lightning) if(team==team_player && creator==other.player.id) {
                ++_owned;
                var _dist=point_distance(x,y,other.player.x,other.player.y);
                if(_dist>_far) {_far=_dist;_slice=id;}
            }
            scrHMGameplayCheck(_owned>=16 && _far>48,"gold pistol produces an extended player-owned arc");
            igg_target=instance_create(_slice.x,_slice.y,Bandit);
            igg_before_kills=GameCont.kills;
        }
        if(ticks==19) scrHMGameplayCheck(!instance_exists(igg_target) && GameCont.kills>igg_before_kills,"lightning kills a distant bandit through normal collision");
        return;
    }
    if(mode=="b121skin") {
        if(ticks==5) {
            scrHMGameplayLane107();
            scrHMGameplayCheck(scrHMPoliceArea107(GameCont.area),"real HQ area");
            for(var _j=0;_j<2;_j++) {
                var _t=instance_create(player.x+128,player.y,_j?SnowTank:GoldSnowTank);
                scrHMGameplayCheck(_t.object_index==GoldSnowTank && _t.sprite_index==sprHM_areas_city_area_49
                    && _t.spr_idle==sprHM_areas_city_area_49 && _t.spr_walk==sprHM_areas_city_area_50
                    && _t.spr_hurt==sprHM_areas_city_area_52 && _t.spr_dead==sprHM_areas_city_area_51,
                    "HQ native and converted tanks have the full police skin");
                scrHMGameplayCheck(_t.team==team_popo && (GameCont.loops>=3 || _t.raddrop==0),"HQ skin preserves police team and early drops");
                instance_destroy(_t);
                var _fx=instance_nearest(player.x+128,player.y,SnowTankExplode);
                scrHMGameplayCheck(instance_exists(_fx) && _fx.sprite_index==sprHM_areas_city_area_53,"police explosion strip");
                with(_fx) event_perform(ev_alarm,1);
                var _wrecks=0;
                with(Corpse) {

                    if(sprite_index==sprHM_areas_city_area_51) _wrecks++;
                }
                scrHMGameplayCheck(_wrecks==_j+1,"one police wreck per tank");
                scrHMGameplayCheck(instance_exists(PopoExplosion),"police blast");
            }
        }
        return;
    }

    if(mode=="b121weapons") {
        if(ticks==1) {
            scrHMGameplayLane107(); igg_list=[];
            for(var _i=1;_i<=maxwep;_i++) if(scrHMIGotGunzWeapon121(_i)) array_push(igg_list,_i);
            scrHMGameplayCheck(array_length(igg_list)==68,"all weapons enumerated");
        }
        if(ticks>=5 && ticks<=5+67*5 && (ticks-5) mod 5==0) {
            var _id=igg_list[(ticks-5) div 5];
            show_debug_message("IGG121 FIRE "+string(_id)+" "+scrHMIGotGunzWeaponKey121(_id));
            with(player) {
                wep=_id;bwep=wep_revolver;reload=0;breload=0;infammo=true;gunangle=0;
                scrFire(_id,false);
            }
            shots++;
        }
        if(ticks==380) scrHMGameplayCheck(shots==68 && instance_exists(player),"all IGOTGUNZ fire events completed");
        return;
    }
    if(ticks!=10) return;
    var _race=player.race,_gold=global.hm_weapon_ids[$ "golden blaster"],_second=global.hm_weapon_ids[$ "golden cracker"];
    if(mode=="b121write") {
        save_set_value("game","hm_igotgunz",true);scrOptionsUpdate();
        scr_loadout_race_set_stored_weapon(_race,_gold);
        scr_loadout_race_set_stored_weapon(Race.Crystal,_second);
        save_set_value("game","hm_igotgunz",false);scrOptionsUpdate();
        scrHMGameplayCheck(UberCont.cwep[_race]==wep_golden_revolver && UberCont.cwep[Race.Crystal]==wep_golden_revolver,"gold save disabled");
        scrSave();
        return;
    }
    if(mode=="b121read") {
        scrHMGameplayCheck(!scrHMIGotGunzEnabled121() && UberCont.cwep[_race]==wep_golden_revolver && scr_loadout_race_get_start_weapon(_race)==wep_golden_revolver,"fallback loaded after restart");
        save_set_value("game","hm_igotgunz",true);scrOptionsUpdate();
        scrHMGameplayCheck(UberCont.cwep[_race]==_gold && UberCont.cwep[Race.Crystal]==_second && scr_loadout_race_get_start_weapon(_race)==_gold && scr_loadout_race_get_start_weapon(Race.Crystal)==_second,"two independent gold saves restored");
        scrSave();
        return;
    }
    if(mode=="b121verify") {
        scrHMGameplayCheck(scrHMIGotGunzEnabled121() && UberCont.cwep[_race]==_gold && UberCont.cwep[Race.Crystal]==_second,"restored gold persists through a second restart");
        return;
    }
    scrHMGameplayLane107();
    UberCont.opt_bossintro=0;scrHMModSet("mod","options","intropan","0");
    var _px=player.x+120,_py=player.y;
    if(mode=="b121fight") {
        var _boss=hm_bosses_gungod_mod_gml_GunGod_create(_px,_py);
        var _shot=instance_create(_px,_py,Bullet1),_hp=_boss.hp;
        _shot.team=team_enemy;_shot.hitid=_boss.hitid;_shot.creator=_boss.id;
        with(_shot) scr_projectile_hit(_boss,2);
        scrHMGameplayCheck(_boss.hp==_hp,"boss immune to own unreflected fire");
        _shot.team=team_player;_shot.deflected=true;
        with(_shot) scr_projectile_hit(_boss,2);
        scrHMGameplayCheck(_boss.hp==_hp-2,"reflected Gun God bullet deals damage");
        instance_destroy(_boss,false);instance_destroy(_shot,false);
        var _tank=instance_create(_px,_py,GoldSnowTank),_grunt=instance_create(_px+55,_py,Grunt);
        scrHMGameplayCheck(_tank.spr_idle==sprGoldTankIdle,"non-HQ keeps the regular gold skin");
        _tank.ammo=16;
        with(_tank) repeat(16) event_perform(ev_alarm,2);
        var _blue=0,_red=0,_rocket=0;
        with(IDPDBullet) if((self[$ "creator"]??noone)==_tank.id) {
            if(team==team_popo && sprite_index==sprIDPDBullet && !scr_can_hit(_grunt,false)) _blue++;
            instance_destroy(id,false);
        }
        with(EnemyBullet4) if((self[$ "creator"]??noone)==_tank.id) _red++;
        with(IDPDRocket) if((self[$ "creator"]??noone)==_tank.id) {
            if(team==team_popo && !scr_can_hit(_grunt,false) && hm_gold_tank_rocket122 && accel==.3 && maxspeed==5*timescale && abs(speed-2*timescale)<.01) _rocket++;
            instance_destroy(id,false);
        }
        show_debug_message("HM121 TANK "+json_stringify({blue:_blue,red:_red,rocket:_rocket,grunt:_grunt.team}));
        scrHMGameplayCheck(_blue==32 && _red==0 && _rocket==1,"all 16 gold tank volleys exclude IDPD");
        instance_destroy(_tank);
        with(SnowTankExplode) if(sprite_index==sprGoldTankExplode) event_perform(ev_alarm,1);
        var _popo=false;
        with(PopoExplosion) if(hitid==HitId.GoldenSnowTank) _popo=team==team_popo && !scr_can_hit(_grunt,false);
        scrHMGameplayCheck(_popo,"IDPD blast on death");
        hm_bosses_guardianboss_mod_gml_GuardianStatue_create(_px+800,_py);
        var _held=false;
        with(CustomObject) if(name=="guardianstatue") {
            rot=55;repeat(20) hm_bosses_guardianboss_mod_gml_GuardianStatue_step();
            _held=rot==55;
        }
        scrHMGameplayCheck(_held,"offscreen pillar retains its charge");
        return;
    }
    if(mode=="b121chief") {
        var _chief=instance_create(_px,_py,Last);
        with(_chief) {
            intro=1;alarm[6]=-1;alarm[7]=-1;drawspr=sprLastIdle;
            scrHMChiefStep1102();
            scrHMGameplayCheck(hm_chief_hq121 && hm_chief_timers122[1]==10 && alarm[1]==-1 && !(self[$ "hm_chief1102"]??false),"native HQ entrance and death retained");
            drawspr=sprLastWarpIn;target=other.player;
            event_perform(ev_alarm,5);
            scrHMGameplayCheck(alarm[1]==max(1,round((10+hp/max_hp*15)*.8)) && hm_chief_summons1115==1,"shared native attack cooldown and gate");
        }
        var _angles=[];
        with(LastBall) if((self[$ "creator"]??noone)==_chief.id) array_push(_angles,direction);
        scrHMGameplayCheck(array_length(_angles)==GameCont.loops && abs(angle_difference(_angles[0],_angles[1]))>0,"loop ball count and fan");
        instance_destroy(_chief,false);
        return;
    }
    if(mode=="b121h2") {
        var _roller=instance_create(0,0,CustomObject),_boss=instance_create(_px,_py,BanditBoss);
        _boss.newintro=-1;
        UberCont.hardmode=true;GameCont.loops=1;
        with(_roller) scrHMReplacementTick1102();
        scrHMGameplayCheck(!variable_instance_exists(_roller,"hm_gungod_rolled") && instance_exists(_boss),"no H1 replacement");
        GameCont.loops=2;
        with(_roller) scrHMReplacementTick1102();
        scrHMGameplayCheck(variable_instance_exists(_roller,"hm_gungod_rolled"),"H2 rolls normally");
    }
}

function scrHMCheckIGotGunzChinese121() {
    var _previous = UberCont.opt_language;
    scrLanguageSet("Simplified Chinese");
    var _seen=0, _distinct={};
    for (var _id=1;_id<=maxwep;++_id) {
        if (!scrHMIGotGunzWeapon121(_id)) continue;
        var _k=scrHMIGotGunzWeaponKey121(_id);
        var _label=loc("Weapons",_id,"Name",scr_weapon_get_name(_id));
        var _hint=loc("Weapons",_id,"Tip",scr_weapon_get_text(_id));
        var _entry=scrHMLocalizationCatalog();
        scrHMGameplayCheck(_label==_entry[$ string_upper(_k)+":NAME"] && _label!=wep_name[_id] && !(_distinct[$ _label]??false),"IGG Chinese name "+_k);
        scrHMGameplayCheck(_hint==_entry[$ string_upper(_k)+":TIP"] && _hint!=wep_text[_id],"IGG Chinese text "+_k);
        _distinct[$ _label]=true;
        ++_seen;
    }
    scrHMGameplayCheck(_seen==68 && scrHMLocalize("IGOTGUNZ")=="枪械扩展" && scrHMLocalize("Golden Seeker")=="黄金追踪弹","IGG Chinese group and hit labels");
    scrLanguageSet("English");
    for (var _w=1;_w<=maxwep;++_w) {
        if (!scrHMIGotGunzWeapon121(_w)) continue;
        scrHMGameplayCheck(scr_weapon_get_name(_w)==wep_name[_w] && scr_weapon_get_text(_w)==wep_text[_w],"original English "+string(_w));
    }
    scrLanguageSet(_previous);
}

function scrHMAudit122() {
    if(ticks==8 && mode=="audit122extra") {
        var _want=variable_instance_get(GameCont,"hm_extra_rolled122")??-1;
        var _got=variable_instance_get(GameCont,"hm_extra_arrived122")??0;
        var _real=0;
        with(enemy) if(self[$ "hm_natural_extra122"]??false) {
            _real++;
            scrHMGameplayCheck(hm_extra && hp>0,"living extra was created by natural room population");
            if(hm_extra_kind=="snowbandit") {
                scrHMGameplayCheck(spr_idle==sprSnowBigBanditIdle && spr_walk==sprSnowBigBanditWalk && spr_fire==sprSnowBigBanditFire && spr_hurt==sprSnowBigBanditHurt,"snow extra uses its own base frames");
                event_perform_object(BanditBoss,ev_alarm,3);
                scrHMGameplayCheck(spr_idle==sprSnowBigBanditTell && spr_walk==sprSnowBigBanditDash,"snow extra keeps charge frames");
                event_perform_object(BanditBoss,ev_alarm,5);
                scrHMGameplayCheck(spr_idle==sprSnowBigBanditIdle && spr_walk==sprSnowBigBanditWalk,"snow extra recovers into snow art");
            }
        }
        show_debug_message("AUDIT122 room="+string(GameCont.area)+" rolled="+string(_want)+" spawned="+string(_got)+" alive="+string(_real));
        scrHMGameplayCheck(_want>=0 && _want<=hm_arkintide_mod_gml_hm_extra_limit(GameCont.loops),"the real room generator rolled exactly once");
        scrHMGameplayCheck(_got==_real && (_want==0 || _real>0),"positive natural roll produced enemies");
        repeat(4) scrHMExtraPopulation1103();
        scrHMGameplayCheck(GameCont.hm_extra_rolled122==_want && GameCont.hm_extra_arrived122==_got,"no rerolls during room step");
        var _old=GameCont.area,_sub=GameCont.subarea;
        for(var _i=0;_i<6;_i++) {
            GameCont.area=[0,scrHMAreaResolve("end"),scrHMAreaResolve("throne"),area_vault,scrHMAreaResolve("palace"),scrHMAreaResolve("HQ")][_i];
            GameCont.subarea=_i<4?1:5;
            scrHMGameplayCheck(scrHMExtraBlocked122(),"excluded area rejects random extra bosses");
        }
        GameCont.area=_old;GameCont.subarea=_sub;
    }
    if(ticks==8 && mode=="audit122bars") {
        var _boss=instance_create(player.x+160,player.y,BanditBoss);
        with(_boss) {
            max_hp=1000;
            scrHMGameplayCheck(!scrHMHighStageBar122(),"1000 is not over the threshold");
            max_hp=1001;
            scrHMGameplayCheck(scrHMHighStageBar122(),"1001 stage HP moves the bar to the HUD");
            hm_extra=true;
            scrHMGameplayCheck(!scrHMHighStageBar122(),"extras stay above their bodies");
        }
        instance_destroy(_boss,false);
        var _custom=instance_create(player.x+160,player.y,CustomEnemy);
        with(_custom) {
            name="BIG BIRD";hp=1001;max_hp=1001;team=1;
            scrHMGameplayCheck(scrHMBossTop1104(),"custom stage boss over 1000 moves to the HUD");
            hm_extra=true;
            scrHMGameplayCheck(!scrHMHighStageBar122(),"high HP custom extra is excluded");
        }
        instance_destroy(_custom,false);
    }
    if(ticks==8 && mode=="audit122mansion") {
        var _moles=0;
        with(CustomEnemy) if(name=="Molefish" || name=="Molesarge") _moles++;
        scrHMGameplayCheck(GameCont.area==area_mansion && _moles>0,"mansion uses custom mole population");
    }
    if(ticks==12 && mode=="audit122spacing") {
        scrHMGameplayLane107();
        scrHMGunnerSpawn122(14160,14160);
        scrHMGunnerSpawn122(14160,14160);
        var _pair=scrHMMatching(CustomEnemy,"name","Minigunner");
        scrHMGameplayCheck(array_length(_pair)>=2,"nearby minigun spawn keeps both rolls");
        scrHMGameplayCheck(point_distance(_pair[0].x,_pair[0].y,_pair[1].x,_pair[1].y)>=96,"minigunners are separated");
    }
    if(ticks==12 && mode=="audit122sewer") {
        repeat(4) {instance_create(player.x+90,player.y,Ratking);instance_create(player.x+130,player.y,SuperFireBaller);}
        scrHMGameplayCheck(scrHMSewerKind122(Ratking)==Rat && scrHMSewerKind122(SuperFireBaller)==FireBaller && scrHMSewerKind122(Gator)==Gator,"sewer caster cap retains the population slot");
    }
    if(ticks==12 && mode=="audit122guard") {
        var _boss=instance_create(player.x+96,player.y,CustomEnemy);
        GameCont.hm_solo_guardian122=_boss;
        repeat(3) {
            instance_create(player.x+64,player.y,Bandit);
            instance_create(player.x+64,player.y,IDPDSpawn);
            scrHMGuardianSweep122();
            scrHMGameplayCheck(instance_number(enemy)==1 && instance_exists(_boss) && !instance_exists(IDPDSpawn) && scrHMExtraBlocked122(),"only Greater Guardian remains after reinforcements");
        }
        instance_destroy(_boss,false);
        scrHMGameplayCheck(!scrHMGuardianOnly122(),"room releases after boss disappears");
    }
    if(mode=="audit122gates" && ticks==110) {
        var _count=0;
        with(IDPDSpawn) if(self[$ "hm_throne_arrival122"]??false) {
            _count++;var _d=scrHMExtraPlayerDistance21103(x,y);
            scrHMGameplayCheck(_d>=5184 && _d<=50176 && visible && !hm_throne_gate_deferred1103,"visible gate remains in the safe ring");
        }
        scrHMGameplayCheck(_count==1+3*GameCont.loops,"7-5 uses exactly the NTT police wave size");
        scrHMGameplayCheck(scrHMExtraBlocked122(),"Throne excludes extra bosses");
    }
    if(mode=="audit122hyper" && ticks==3) {
        var _slug=instance_create(player.x+36,player.y,HyperSlug);
        scrHMGameplayCheck(_slug.sprite_index==sprPopoSlug && _slug.spr_fade==sprIDPDBulletHit,"blue slug and blue impact");
        with(_slug) {speed=0;event_perform_object(HyperSlug,ev_step,ev_step_normal);event_perform_object(HyperSlug,ev_other,7);}
        scrHMGameplayCheck(!instance_exists(_slug),"blue slug expires through native event");
        var _plain=instance_create(player.x+120,player.y,Explosion);
        instance_destroy(instance_create(player.x+128,player.y,HyperGrenade));
        var _changed=0;
        with(Explosion) if(self[$ "hm_hyper_art122"]??false) {
            _changed++;scrHMGameplayCheck(mask_index==_plain.mask_index && damage==_plain.damage && sprite_index==_plain.sprite_index,"launcher changes only the draw path");
        }
        scrHMGameplayCheck(_changed==1 && _plain.visible,"ordinary explosions remain unchanged");
    }
}

function scrHMCheckWeapons28() {
    if(ticks==1) {
        scrHMGameplayLane107();
        var _keys=["hyper wrench","burst pistol","splinter wave gun","smart crossbow"];
        var _sprites=[sprWrench,sprRevolver,sprCrossbow,sprWaveGun];
        for(var _i=0;_i<4;++_i) {
            var _id=scrHMIGotGunzWeaponId121("weapon:igotgunz/"+_keys[_i]);
            var _spr=scr_weapon_get_sprite(_id);
            scrHMGameplayCheck(scr_weapon_is_valid(_id) && sprite_exists(_spr) && !array_contains(_sprites,_spr),"unique valid weapon art "+_keys[_i]);
            array_push(_sprites,_spr);
            scrHMGameplayCheck(global.hm_weapon_ids[$ _keys[_i]]==_id,"lookup by name "+_keys[_i]);
        }
        with(player) {
            infammo=false;clicked=false;gunangle=0;accuracy=1;
            wep=global.hm_weapon_ids[$ "burst pistol"];reload=0;can_shoot=true;
            ammo[Ammo.Bullets]=4;
        }
    }
    if(ticks>=4 && ticks<=8) {
        with(player) {
            var _press=KeyCont.press_fire[index],_hold=KeyCont.hold_fire[index];
            KeyCont.press_fire[index]=(other.ticks==4);KeyCont.hold_fire[index]=true;
            gunangle=0;accuracy=1;
            var _before=ammo[Ammo.Bullets],_num=instance_number(Bullet1);
            scrPlayerFiring();
            KeyCont.press_fire[index]=_press;KeyCont.hold_fire[index]=_hold;
            scrHMGameplayCheck(ammo[Ammo.Bullets]==max(0,_before-1),"one bullet per loaded tick "+string(other.ticks)+" before="+string(_before)+" now="+string(ammo[Ammo.Bullets]));
            scrHMGameplayCheck(instance_number(Bullet1)==_num+(_before>0),"no dry-fire or missing bullet");
        }
    }
    if(ticks==9) {
        scrHMGameplayCheck(player.ammo[Ammo.Bullets]==0,"held pistol uses all four rounds");
        with(Bullet1) scrHMGameplayCheck(creator==other.player && team==other.player.team && speed>0,"pistol attribution");
    }
    if(ticks==12 || ticks==28 || ticks==46) {
        with(player) {
            var _press=KeyCont.press_fire[index],_hold=KeyCont.hold_fire[index],_wave=other.ticks==46;
            KeyCont.press_fire[index]=true;KeyCont.hold_fire[index]=false;
            wep=global.hm_weapon_ids[$ (_wave?"splinter wave gun":"hyper wrench")];
            accuracy=1;gunangle=0;infammo=false;speed=0;
            if(other.ticks==12) {wepangle=0;reload=0;can_shoot=true;}
            if(_wave) ammo[Ammo.Bolts]=1;
            else scr_skill_set(mut_long_arms,other.ticks==28?1:0);
            scrPlayerFiring();
            KeyCont.press_fire[index]=_press;KeyCont.hold_fire[index]=_hold;
            if(_wave) {
                scrHMGameplayCheck(reload==26 && ammo[Ammo.Bolts]==0,"wave consumes one bolt");
                scrHMGameplayCheck(instance_number(Splinter)==2 && !instance_exists(Bolt),"pair of splinters on first wave");
            } else {
                var _slash=instance_find(Slash,0);
                scrHMGameplayCheck(reload==11 && instance_exists(_slash) && _slash.damage==12 && _slash.creator==id && _slash.team==team,"wrench hit and owner");
                scrHMGameplayCheck(_slash.longarms==(other.ticks==28?1:0) && (other.ticks!=28 || _slash.x-x>=19),"long arms reach");
                scrHMGameplayCheck(abs(wepangle)>0 && hspeed>0,"wrench swing and forward impulse");
            }
        }
    }
    if(ticks==51) {
        var _n=0,_left=false,_right=false;
        with(Splinter) {
            if(creator==other.player && team==other.player.team) _n++;
            if(vspeed>0) _left=true;
            if(vspeed<0) _right=true;
        }
        scrHMGameplayCheck(_n>=6 && _left && _right && !instance_exists(Bolt),"follow-up wave angles and ownership "+string(_n));
    }
    if(ticks==62) {
        with(projectile) instance_destroy(id,false);
        with(player) {
            gunangle=0;wep=wep_wave_gun;
            scrFire(wep,false);
        }
        scrHMGameplayCheck(instance_number(Bullet2)==2 && instance_number(Splinter)==0,"normal Wave Gun still fires shells");
    }
}

// Real room, real weapon callbacks and isolated file IO at both update rates.
function scrHMGameplayMobile123() {
    if(ticks==1) {
        scrHMGameplayLane107();
        var _path=scrHMPrivateFile(savefile), _opts=global.hm_module_vars[$ "mod:options"];
        var _old="0*1*1*0*1*0*1*1", _full=_old+"*1*0*0*1*1";
        scrHMGameplayCheck(scrHMSettingsWrite123(_path,_old),"legacy Hardmode file written");
        scrHMGameplayCheck(hm_options_mod_gml_basicload() && _opts.intropan=="0" && _opts.grillskills=="0","synchronous legacy options");
        hm_options_mod_gml_game_start();
        scrHMGameplayCheck(scrHMSettingsRead123(_path)==_old,"starting a room cannot overwrite options");
        hm_options_mod_gml_basicsave();
        scrHMGameplayCheck(scrHMSettingsRead123(_path)==_full,"all thirteen fields serialized");
        _opts.intropan="1"; _opts.bossbars="1"; hm_options_mod_gml_basicsave();
        _opts.bossbars="0";
        scrHMGameplayCheck(hm_options_mod_gml_basicload() && _opts.intropan=="1" && _opts.bossbars=="1","explicit save and reload");
        scrHMStringSave("1*0*truncated",savefile);
        scrHMGameplayCheck(hm_options_mod_gml_basicload() && _opts.intropan=="0" && _opts.bossbars=="0","invalid settings recover previous full record");
        hm_options_mod_gml_basicsave();
        instance_create(14448,14288,Bandit);
        sleeper123=instance_create(14384,14256,MeleeFake);
        scrHMGameplayCheck(sleeper123.image_number==14 && sleeper123.image_index<1,"assassin starts with closed eye");
        for(var _j=0; _j<5; ++_j) instance_create(14160,14096+_j*32,Wall);
        with(player) {gunangle=0;hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_fire();}
        shot123=noone;
        with(CustomProjectile) if(hm_bomb123) other.shot123=id;
        scrHMGameplayCheck(instance_exists(shot123),"Bomb Launcher spawned a bomb");
        shot123.direction=0; shot123.speed=16*timescale;
        bounced123=false;
    }
    if(ticks>=2 && ticks<50) {
        scrHMGameplayCheck(instance_exists(sleeper123) && sleeper123.sprite_index==sprMeleeFake
            && sleeper123.image_index>=0 && sleeper123.image_index<14,"sleeping assassin stays on its own sheet");
        scrHMGameplayCheck(instance_exists(shot123),"bomb retains fuse during wall bounce");
        with(shot123) {
            scrHMGameplayCheck(!place_meeting(x,y,Wall),"bomb outside wall after physics");
            if(hspeed<0 && hm_impact123>=0) other.bounced123=true;
        }
    }
    if(ticks==50) {
        scrHMGameplayCheck(bounced123,"bomb reflected away from the wall");
        // Cover a point-blank launch that begins inside the solid masks.
        with(player) {gunangle=0;hm_IGotGunz_Bomb_Launcher_wep_gml_weapon_fire();}
        embedded123=noone;
        with(CustomProjectile) if(hm_bomb123 && id!=other.shot123) other.embedded123=id;
        with(embedded123) {
            x=14160; y=14160;direction=0;speed=12*timescale;
            hm_clear_x123=x;hm_clear_y123=y;
            scrHMGameplayCheck(place_meeting(x,y,Wall),"point blank fixture starts in solid wall");
            scrHMBombTravel123();
            scrHMGameplayCheck(!place_meeting(x,y,Wall) && hspeed<0 && x<14160,
                "embedded bomb exits on the launch side");
        }
        sleeper123.hp-=1;
    }
    if(ticks==53) {
        scrHMGameplayCheck(instance_exists(embedded123) && embedded123.x<14160,
            "embedded bomb stays outside wall after collision dispatch");
    }
    if(ticks==65) {
        scrHMGameplayCheck(!instance_exists(shot123),"bomb fuse expires");
        scrHMGameplayCheck(!instance_exists(sleeper123),"damaged assassin wakes");
        var _count=0;
        with(Floor) if(sprite_index==sprFloor4 || sprite_index==sprFloor104B) { _count+=1; }
        scrHMGameplayCheck(_count==array_length(scrHMMatching(Floor,"sprite_index",sprFloor4,sprFloor104B)),
            "two-sprite floor filter matches native enumeration");
        scrHMGameplayCheck(array_length(scrHMMatching(Wall,"object_index",Wall))>=5,
            "single-field filter sees lane walls");
        scrHMGameplayCheck(array_length(scrHMMatching(Wall,"hm_nonexistent_field123",undefined))==instance_number(Wall),
            "missing-field filter semantics retained");
    }
}

// Cover all subimages, the child sprite, and both wake paths in a live room.
function scrHMGameplayAssassin31() {
    if(ticks==1) {
        scrHMGameplayLane107();
        with(MeleeFake) instance_destroy(id,false);
        instance_create(14448,14288,Bandit);
        sleeper31=instance_create(player.x+108,player.y,MeleeFake);
        other31=instance_create(player.x+108,player.y+32,MeleeFake);
        jungle31=instance_create(player.x+108,player.y+80,JungleAssassinHide);
        scrHMGameplayCheck(sleeper31.sprite_index==sprMeleeFake && sleeper31.image_number==14
            && sleeper31.image_index<1,"starts lying down");
        sleeper31.image_index=1;
        sleeper31.image_xscale=-1;
        other31.image_xscale=1;
        visited31=1;
    }
    if(ticks>1 && ticks<100) {
        scrHMGameplayCheck(instance_exists(sleeper31) && sleeper31.sprite_index==sprMeleeFake
            && sleeper31.image_speed==0 && sleeper31.image_index>=0 && sleeper31.image_index<14,
            "assassin blink stays in bounds");
        visited31=visited31 | (1 << floor(sleeper31.image_index));
        scrHMGameplayCheck(instance_exists(jungle31) && jungle31.sprite_index==sprJungleAssassinHide,
            "jungle assassin retains its foliage");
    }
    if(ticks==100) {
        scrHMGameplayCheck(visited31==16383,"all fourteen frames played");
        sleeper31.hp-=1;
    }
    if(ticks==105) {
        scrHMGameplayCheck(!instance_exists(sleeper31) && instance_number(MeleeBandit)==1
            && instance_exists(other31),"only the injured sleeper wakes");
        player.x=other31.x-24; player.y=other31.y;
    }
    if(ticks==110) {
        // JungleAssassin inherits MeleeBandit, so count exact types.
        var _normal=0;
        with(MeleeBandit) if(object_index==MeleeBandit) _normal++;
        scrHMGameplayCheck(!instance_exists(other31) && _normal==2,
            "nearby player wakes the other assassin");
        scrHMGameplayCheck(!instance_exists(jungle31) && instance_number(JungleAssassin)==1,
            "foliage wakes into the jungle variant");
    }
}
