function scrHMGameplayProgression118() {
    if (mode == "b25sync120") scrHMGameplayB25Sync120();
    if (mode == "progression118") scrHMGameplayHQTanks118();
    if (mode == "tankportrait119") scrHMGameplayHQTankPortrait119();
    if (mode == "bossanim119") scrHMGameplayBossAnimation119();
    if (mode == "cursedaura119") scrHMGameplayCrystalAura119();
    if (string_pos("savewalk119", mode) == 1) scrHMGameplaySaveWalk119();
    if (string_pos("hqmusic119", mode) == 1) scrHMGameplayHQMusic119();
    if (mode != "clear118") return;
    if (ticks == 20) {
        var _chance = [0, 5, 10, 15, 80, 80, 80];
        var _loops = [0, 1, 2, 3, 16, 20, 40];
        for (var _i = 0; _i < array_length(_loops); ++_i)
            scrHMGameplayCheck(round(scrHMCavesCurseChance118(_loops[_i]) * 100) == _chance[_i],
                "crystal entrance probability uses five percentage points per loop");
        scrHMGameplayCheck(scrHMHQSize118(40, 0) == 40 && scrHMHQSize118(40, 1) == 46
            && scrHMHQSize118(40, 3) == 58 && scrHMHQSize118(40, 12) == 58,
            "HQ generation bonus enlarges the map with a bounded increment");
        var _caves = scrHMAreaResolve("caves");
        var _old = [GameCont.area, GameCont.subarea, GameCont.lastarea, GameCont.loops,
            variable_instance_get(GameCont, "hm_caves_waypoint118")];
        with (GameCont) {
            area = _caves; subarea = 1; lastarea = area_vault; loops = 20;
            hm_caves_waypoint118 = -1;
            scrHMCavesEntrance118();
            scrHMGameplayCheck(area == _caves, "a crown vault return preserves its cave route");
            lastarea = area_desert;
            scrHMCavesEntrance118();
            scrHMGameplayCheck(area == scrHMAreaResolve("cavesinv"), "a guaranteed reroute enters cursed caves");
            area = _caves;
            scrHMCavesEntrance118();
            scrHMGameplayCheck(area == _caves, "the same waypoint does not roll a second time");
            area = _old[0]; subarea = _old[1]; lastarea = _old[2]; loops = _old[3];
            hm_caves_waypoint118 = _old[4];
        }

        with (enemy) instance_destroy(id, false);
        with (becomenemy) instance_destroy(id, false);
        with (VanSpawn) instance_destroy(id, false);
        var _spot = instance_nearest(player.x, player.y, Floor);
        var _actors = [
            instance_create((_spot.bbox_left + _spot.bbox_right) * .5, (_spot.bbox_top + _spot.bbox_bottom) * .5, RavenFly),
            instance_create((_spot.bbox_left + _spot.bbox_right) * .5, (_spot.bbox_top + _spot.bbox_bottom) * .5, Freak),
            instance_create((_spot.bbox_left + _spot.bbox_right) * .5, (_spot.bbox_top + _spot.bbox_bottom) * .5, PopoFreak)
        ];
        scrHMGameplayCheck(scr_check_enemies(), "natural enemies still keep the exit closed");
        for (var _i = 0; _i < array_length(_actors); ++_i) _actors[_i].hm_clear_exempt118 = true;
        scrHMGameplayCheck(scrHMClearExemptCount118() == 3, "only tagged late and revived actors are exempt");
        scrHMGameplayCheck(!scr_check_enemies(), "live exempt actors do not hold the portal closed");
        _actors[1].hm_clear_exempt118 = false;
        scrHMGameplayCheck(scr_check_enemies(), "an ordinary Freak still blocks the portal");
        for (var _i = 0; _i < array_length(_actors); ++_i) instance_destroy(_actors[_i], false);
    }
}

function scrHMGameplayHQTanks118() {
    if (ticks == 1) {
        scrHMModSet("mod", "options", "intropan", "1");
        scrHMModSet("mod", "options", "bossoutros", "1");
        scrHMModSet("mod", "options", "bossportraits", "1");
        scrHMGameplayCheck(GameCont.area == scrHMAreaResolve("HQ"), "actual HQ room generated");
        if (GameCont.subarea == 3) {
            scrHMGameplayCheck(scrHMHQPendingTank118(true), "live tank portal blocks early stage clear");
            var _group = scrHMBossGroups115()[$ "hqtank"];
            scrHMGameplayCheck(_group.expected == 1 + floor(GameCont.loops / 2),
                "actual HQ-3 reserves one extra tank per two loops");
        } else scrHMGameplayCheck(scrHMHQPendingTank118() == (GameCont.loops > 0),
            "ordinary HQ gets one extra tank portal only after Loop0");
    }
    if (ticks == 180) {
        var _tanks = [];
        with (CustomEnemy) if (name == "IDPDTank") array_push(_tanks, id);
        if (GameCont.subarea != 3) {
            scrHMGameplayCheck(array_length(_tanks) == (GameCont.loops > 0 ? 1 : 0),
                "regular HQ tank arrives through the natural portal");
            if (array_length(_tanks) > 0) scrHMGameplayCheck(!(_tanks[0][$ "hm_hq_tank_boss118"] ?? false),
                "a regular tank retains its ordinary behavior");
            return;
        }
        var _group = scrHMBossGroups115()[$ "hqtank"];
        scrHMGameplayCheck(array_length(_tanks) == _group.expected && scrHMBossGroupAlive115(_group) == _group.expected,
            "all HQ-3 tanks emerged through the normal portal");
        scrHMGameplayCheck(_group.entry_count == 1 && _group.entry_done
            && _group.entry.title == "IDPD TANK" && _group.entry.portrait == sprBigPortrait,
            "one group entry includes the Robot B portrait");
        var _boss = _tanks[0];
        var _expected_hp = GameCont.loops > 0 ? round(500 * (1 + GameCont.loops / 20)) * 1.3 : 500;
        scrHMGameplayCheck(abs(_boss.max_hp - _expected_hp) < .01,
            "HQ boss has a 500 HP base and the same loop bonus as other bosses");
        scrHMGameplayCheck(_boss.hm_hq_tank_van_at118 - _boss.hm_hq_tank_unit_at118 == 840,
            "natural counters begin at eight and thirty-six seconds");
        var _units = instance_number(Grunt) + instance_number(Inspector) + instance_number(Shielder);
        var _elites = instance_number(EliteGrunt) + instance_number(EliteInspector) + instance_number(EliteShielder);
        with (_boss) {
            hm_hq_tank_unit_at118 = 1;
            hm_hq_tank_van_at118 = 1;
            scrHMHQTanksCombatTick118();
        }
        scrHMGameplayCheck(_boss.hm_hq_tank_unit_at118 == 240 && _boss.hm_hq_tank_van_at118 == 1080,
            "reinforcement clocks reset to their original cadence");
        var _unit_portal = noone, _van_portal = noone;
        with (IDPDSpawn) if (self[$ "hm_hq_unit118"] ?? false) {_unit_portal = id; break;}
        with (VanSpawn) if (self[$ "hm_hq_van118"] ?? false) {_van_portal = id; break;}
        scrHMGameplayCheck(instance_exists(_unit_portal) && instance_exists(_van_portal)
            && !(_van_portal[$ "hm_tank108"] ?? false), "distinct real unit and police van portals are queued");
        with (_unit_portal) event_perform(ev_alarm, 1);
        scrHMGameplayCheck(instance_number(Grunt) + instance_number(Inspector) + instance_number(Shielder) == _units + 1,
            "unit portal emits one normal unit");
        scrHMGameplayCheck(instance_number(EliteGrunt) + instance_number(EliteInspector) + instance_number(EliteShielder) == _elites + 1,
            "unit portal emits one elite unit");
        var _vans = instance_number(Van);
        with (_van_portal) event_perform(ev_alarm, 1);
        scrHMGameplayCheck(instance_number(Van) == _vans + 1, "van portal emits an ordinary police van");
        for (var _i = 0; _i < array_length(_tanks) - 1; ++_i)
            with (_tanks[_i]) {hp = 0; instance_destroy();}
        scrHMGameplayCheck(_group.exit_count == 0, "no death show before the last tank");
        with (_tanks[array_length(_tanks) - 1]) {hp = 0; instance_destroy();}
    }
    if (ticks == 215 && GameCont.subarea == 3) {
        var _group = scrHMBossGroups115()[$ "hqtank"];
        scrHMGameplayCheck(_group.exit_count == 1 && _group.exit_done, "one group death show after all tanks are gone");
    }
}

function scrHMGameplayHQTankPortrait119() {
    if (ticks == 1) {
        scrHMModSet("mod", "options", "intropan", "1");
        scrHMModSet("mod", "options", "bossportraits", "1");
        var _reference = 1 + sprite_get_bbox_bottom(sprHMMessengerPortrait1103)
            - sprite_get_bbox_top(sprHMMessengerPortrait1103);
        scrHMGameplayCheck(_reference == 170, "Messenger's visible portrait reference is 170 native pixels");
        var _sizes = [[320, 180], [320, 240], [426, 240], [520, 240], [520, 270]];
        for (var _i = 0; _i < array_length(_sizes); ++_i) {
            var _w = _sizes[_i][0], _h = _sizes[_i][1];
            var _lead = scrHMHQTanksPortraitLayout119(_w * 0.60, _w, _h);
            var _tail = scrHMHQTanksPortraitLayout119(_w * 0.33, _w, _h);
            var _full_height = 158 * _lead.scale, _full_width = 144 * _lead.scale;
            var _offset = scrHMHQTanksPortraitOffset119(_h);
            var _old_height = min(_h * 0.52, _w * 0.54 / 144 * 158);
            scrHMGameplayCheck(_full_height > _old_height * 1.2 && _full_height <= _reference,
                "full Robot B artwork is at least 20 percent taller and no taller than Messenger");
            scrHMGameplayCheck(_lead.top >= _h * 0.04 && _tail.left >= _w * 0.06
                && _lead.left + _full_width <= _w * 0.88,
                "settled slide keeps the full art inside mobile viewport margins");
            scrHMGameplayCheck(_lead.top + _full_height <= _h * 0.4 + _offset - 7.5
                && _h * 0.5 + _offset + 30 <= _h - 1.5,
                "tank art clears the title and the splat clears the lower edge");
        }
        hm_tank_portrait_rendered119 = false;
        hm_tank_portrait_recorder119 = instance_create(x, y, CustomObject);
        with (hm_tank_portrait_recorder119) {
            name = "test_tank_portrait119";
            owner = other.id;
            on_draw = scrHMScriptRef(scrHMGameplayHQTankPortraitDraw119);
        }
    }
    if (ticks == 170) {
        scrHMGameplayCheck(hm_tank_portrait_rendered119 && file_exists(game_directory + "tank-portrait119.png"),
            "the actual HQ-3 intro drew the enlarged art and its localized title");
        scrHMGameplayCheck(!instance_exists(HMWorld.hm_portrait_active) && player.can_walk,
            "portrait completion restores movement on the same schedule");
        if (instance_exists(hm_tank_portrait_recorder119)) instance_destroy(hm_tank_portrait_recorder119, false);
    }
}

function scrHMGameplayHQTankPortraitDraw119() {
    if (!instance_exists(owner) || owner.hm_tank_portrait_rendered119) return;
    var _intro = HMWorld.hm_portrait_active;
    if (!instance_exists(_intro) || (_intro[$ "hm_boss_kind115"] ?? "") != "hqtank"
        || _intro.bossx > view_width * 0.55) return;
    scrHMGameplayCheck(_intro.spr[1] == sprBigPortrait
        && _intro.bossname == "IDPD#TANK"
        && abs(_intro.customheight - scrHMHQTanksPortraitOffset119(view_height)) < 0.01,
        "live HQ tank uses Robot B and the title-safe anchor");

    var _surface = surface_create(ceil(view_width), ceil(view_height));
    if (!surface_exists(_surface)) return;
    var _font = draw_get_font(), _ha = draw_get_halign(), _va = draw_get_valign();
    var _color = draw_get_color(), _alpha = draw_get_alpha();
    var _world = matrix_get(matrix_world), _view = matrix_get(matrix_view), _projection = matrix_get(matrix_projection);
    var _camera = camera_create_view(0, 0, view_width, view_height, 0, noone, -1, -1, 0, 0);
    surface_set_target(_surface);
    draw_clear_alpha(c_black, 1);
    matrix_set(matrix_world, matrix_build_identity());
    camera_apply(_camera);
    hm_bosses_bossintros_mod_gml_draw_gui();
    surface_reset_target();
    surface_save(_surface, game_directory + "tank-portrait119.png");
    surface_free(_surface);
    camera_destroy(_camera);
    matrix_set(matrix_world, _world);
    matrix_set(matrix_view, _view);
    matrix_set(matrix_projection, _projection);
    draw_set_font(_font);
    draw_set_halign(_ha);
    draw_set_valign(_va);
    draw_set_color(_color);
    draw_set_alpha(_alpha);
    owner.hm_tank_portrait_rendered119 = true;
}

function scrHMGameplayHQMusic119() {
    var _side_b = custom_sound_check(mus106b);
    if (mode == "hqmusic119cold") {
        if (ticks != 1) return;
        with (MusCont) event_perform(ev_alarm, 11);
        scrHMGameplayHQMusicTrace119("cold");
        scrHMGameplayCheck(GameCont.area == area_hq && GameCont.subarea == 5
            && MusCont.song == _side_b && audio_is_playing(MusCont.music_sound),
            "cold entry to the original HQ-5 arena starts the real Side B playback");
        return;
    }
    if (mode == "hqmusic119early") {
        if (ticks != 1) return;
        scrHMGameplayCheck(MusCont.song == custom_sound_check(mus106)
            && audio_is_playing(MusCont.music_sound), "early HQ still uses Side A for Fish");
        var _before_race = player.race;
        player.race = Race.Rogue;
        scrHMGameplayCheck(scrHMHQMusicTrack119() == mus106b, "early HQ still selects Side B for Rogue");
        player.race = _before_race;
        return;
    }
    if (ticks == 25) {
        scrHMGameplayCheck(GameCont.area == scrHMAreaResolve("HQ") && GameCont.subarea == 4
            && MusCont.song == _side_b && audio_is_playing(MusCont.music_sound),
            "natural HQ-4 starts the actual Side B audio");
        audio_sound_set_track_position(MusCont.music_sound, 12);
        hm_hq_music119_handle = MusCont.music_sound;
        hm_hq_music119_position = audio_sound_get_track_position(hm_hq_music119_handle);
        hm_hq_music119_checked = false;
        scrHMGameplayHQMusicTrace119("departure");
        GameCont.skillpoints = 0;
        GameCont.ultrapoints = 0;
        GameCont.crownpoints = 0;
        GameCont.can_advance_stage = true;
        GameCont.is_level_ended = true;
        room_restart();
        return;
    }
    if (ticks == 26 || ticks == 140) scrHMGameplayHQMusicTrace119("arrival check");
    if (ticks > 25 && !(self[$ "hm_hq_music119_checked"] ?? false)
        && GameCont.area == area_hq && GameCont.subarea == 5) {
        with (MusCont) event_perform(ev_alarm, 11);
        scrHMGameplayCheck(MusCont.song == _side_b && MusCont.music_sound == hm_hq_music119_handle
            && audio_is_playing(hm_hq_music119_handle), "HQ-5 preserves the original HQ-4 Side B handle");
        scrHMGameplayCheck(audio_sound_get_track_position(hm_hq_music119_handle) + 0.01 >= hm_hq_music119_position,
            "Side B playback does not rewind on the real HQ room transition");
        hm_hq_music119_checked = true;
        with (MusCont) event_perform(ev_alarm, 2);
        var _combat_handle = MusCont.music_sound;
        with (MusCont) event_perform(ev_alarm, 11);
        scrHMGameplayCheck(MusCont.song == custom_sound_check(musBoss8) && MusCont.music_sound == _combat_handle,
            "HQ room maintenance preserves an explicit later boss combat cue");
    }
    if (ticks == 140) scrHMGameplayCheck(hm_hq_music119_checked,
        "native room transition reached and verified the actual HQ-5 arena");
}

function scrHMGameplayHQMusicTrace119(_label) {
    show_debug_message("HARDMODE HQMUSIC119 " + json_stringify({label:_label, tick:ticks,
        area:GameCont.area, subarea:GameCont.subarea, lastarea:GameCont.lastarea, lastsubarea:GameCont.lastsubarea,
        track:MusCont.song, expected:custom_sound_check(mus106b), handle:MusCont.music_sound,
        playing:audio_is_playing(MusCont.music_sound), owner:variable_instance_get(MusCont,"hm_music_area112"),
        theme:variable_instance_get(MusCont,"hm_music_desired")}));
}

function scrHMGameplayBossAnimation119() {
    if (mode != "bossanim119") return;
    if (ticks == 20) {
        scrHMGameplayLane107();
        scrHMGameplayNoReplacement1115();
        // Normal Hardmode removes every BanditBoss outside the stage-3
        // encounter. Keep the native post-intro actor in its real stage.
        GameCont.subarea = 3;
        GameCont.maxsubarea = scrAreaGetMaxSubarea(GameCont.area);
        GameCont.finalsubarea = (GameCont.subarea == GameCont.maxsubarea);
        HMWorld.hm_boss_room115 = "";
        scrHMModSet("mod", "options", "intropan", "1");
        scrHMModSet("mod", "options", "bossoutros", "1");
        UberCont.opt_bossintro = 1;
        animboss119 = instance_create(player.x + 64, player.y, BanditBoss);
        animboss119.hp = 100000;
        animboss119.max_hp = 100000;
        animbullet119 = instance_create(player.x + 24, player.y - 24, EnemyBullet1);
        with (animbullet119) speed = 4 * timescale;
        with (animboss119) {
            alarm[1] = 120;
            intro = 125;
            sprite_index = sprBanditBossIdle;
            image_index = 0;
            image_speed = 0.4 * timescale;
            speed = 0;
            scrBossIntro(0, true);
        }
        animbullet_x119 = animbullet119.x;
        animboss_x119 = animboss119.x;
        animdeath_at119 = -1;
        show_debug_message("HARDMODE BOSSANIM119 ENTRY boss=" + string(animboss119) + " bullet=" + string(animbullet119));
        scrHMGameplayCheck(animboss119.hm_portrait_frozen && instance_exists(HMWorld.hm_portrait_active),
            "real native boss entry captures the same actor and scene");
    }
    if (ticks == 24) {
        scrHMGameplayCheck(instance_exists(animboss119) && instance_exists(animbullet119),
            "focused boss and legacy projectile remain in the active presentation");
        scrHMGameplayCheck(animboss119.image_index > 0.2 && animboss119.image_speed == 0,
            "the focused boss pose advances without an engine animation-end event");
        scrHMGameplayCheck(animboss119.x == animboss_x119 && animboss119.alarm[1] < 0
            && animbullet119.x == animbullet_x119 && !player.can_walk && scrHMBossPresentationProtected115(),
            "movement, attacks, bullets and player controls stay frozen");
        var _pause = UberCont.paused, _frame = animboss119.image_index;
        UberCont.paused = true;
        with (HMWorld.hm_portrait_active) scrHMBossCinematicAdvance119(3);
        UberCont.paused = _pause;
        scrHMGameplayCheck(animboss119.image_index == _frame, "manual pause stops presentation frames");
    }
    if (ticks >= 82 && (self[$ "animdeath_at119"] ?? -1) < 0 && !instance_exists(HMWorld.hm_portrait_active)) {
        scrHMGameplayCheck(instance_exists(animboss119) && instance_exists(player),
            "the camera test actors are still present when the entry settles");
        show_debug_message("HARDMODE BOSSANIM119 RELEASE " + json_stringify({tick:ticks, walk:player.can_walk,
            frozen:animboss119.hm_portrait_frozen, attack:animboss119.alarm[1]}));
        scrHMGameplayCheck(player.can_walk && !animboss119.hm_portrait_frozen && animboss119.alarm[1] >= 0,
            "normal actor timing resumes after entry");
        animdeath_at119 = ticks;
        with (animboss119) {hp = 0; instance_destroy();}
    }
    if ((self[$ "animdeath_at119"] ?? -1) >= 0 && ticks == animdeath_at119 + 4) {
        var _group = scrHMBossGroups115()[$ "bandit"];
        var _intro = HMWorld.hm_portrait_active;
        animcorpse119 = _group[$ "hm_defeat_visual119"] ?? noone;
        scrHMGameplayCheck(instance_exists(_intro) && (_intro[$ "hm_boss_exit115"] ?? false)
            && instance_exists(animcorpse119), "actual final death presentation owns its exact animated corpse");
        var _visual = noone;
        with (_intro) _visual = scrHMBossCinematicFocus119();
        scrHMGameplayCheck(_visual == animcorpse119, "death camera uses the real visual body");
        animcorpse_frame119 = animcorpse119.image_index;
    }
    if ((self[$ "animdeath_at119"] ?? -1) >= 0 && ticks == animdeath_at119 + 10) {
        scrHMGameplayCheck(instance_exists(animcorpse119) && animcorpse119.image_index > animcorpse_frame119
            && !player.can_walk && scrHMBossPresentationProtected115(),
            "death body continues its native animation while the player remains protected");
    }
    if (ticks == 135) scrHMGameplayCheck((self[$ "animdeath_at119"] ?? -1) >= 0,
        "the native entry completes and the death presentation runs");
}

function scrHMGameplaySaveWalkInput119() {
    if (!(variable_instance_get(HMGameplayTest, "hm_savewalk_hold119") ?? false)) return;
    KeyCont.touch[index] = true;
    KeyCont.precisemovement[index] = true;
    KeyCont.dir_move[index] = 0;
    KeyCont.moving[index] = 1;
    KeyCont.hold_east[index] = true;
    KeyCont.hold_west[index] = false;
    KeyCont.hold_nort[index] = false;
    KeyCont.hold_sout[index] = false;
    KeyCont.hold_spec[index] = false;
    KeyCont.hold_fire[index] = false;
}

function scrHMGameplayLegacyWalkSave119() {
    var _saved = buffer_load(savegame_file), _replacement = buffer_create(65535, buffer_grow, 1);
    for (var _i = 0; _i < 3; ++_i) {
        var _part = buffer_read(_saved, buffer_u8);
        var _payload = buffer_read(_saved, buffer_string);
        if (_part == SavegamePart.PlayerData) {
            var _rows = json_parse(_payload);
            scrHMGameplayCheck(variable_struct_exists(_rows[0], "hm_saved_walk_cap119"),
                "fresh saves record a separate rate-independent cap");
            variable_struct_remove(_rows[0], "hm_saved_walk_cap119");
            _payload = json_stringify(_rows);
        }
        buffer_write(_replacement, buffer_u8, _part);
        buffer_write(_replacement, buffer_string, _payload);
    }
    buffer_save(_replacement, savegame_file);
    buffer_delete(_replacement);
    buffer_delete(_saved);
}

function scrHMGameplaySaveWalk119() {
    if (ticks == 20) {
        scrHMGameplayLane107();
        if (mode == "savewalk119legacy") with (player) scrPlayerRaceChange(Race.Plant);
        scr_skill_set(mut_extra_feet, 1);
        hm_savewalk_race119 = player.race;
        hm_savewalk_cap119 = player.maxspeed / timescale;
        hm_savewalk_from119 = game_get_speed(gamespeed_fps);
        hm_savewalk_x119 = player.x;
        hm_savewalk_hold119 = true;
    }
    if (ticks == 46) {
        hm_savewalk_first119 = player.x - hm_savewalk_x119;
        scrHMGameplayCheck(hm_savewalk_first119 > 50, "real analog input moved before disk save");
        hm_savewalk_hold119 = false;
        scrSavegameSave();
        if (mode == "savewalk119legacy") scrHMGameplayLegacyWalkSave119();
        instance_destroy(player, false);
        hm_savewalk_to119 = mode == "savewalk119same" ? hm_savewalk_from119 : (hm_savewalk_from119 == 30 ? 60 : 30);
        UberCont.opt_framerate = hm_savewalk_to119;
        save_set_value("options", "framerate", hm_savewalk_to119);
        scrHMClockApply1117(hm_savewalk_to119);
        scrHMGameplayCheck(scrSavegameLoad(), "continue loads the real disk save at its current rate");
        player = instance_find(Player, 0);
        scrHMGameplayCheck(instance_exists(player) && player.race == hm_savewalk_race119 && player.footextra == 1,
            "continue preserves race and Extra Feet instead of resetting movement modifiers");
        scrHMGameplayCheck(abs(player.maxspeed / timescale - hm_savewalk_cap119) < 0.01,
            "decoded logical movement cap survives the clock change");
        GameCont.can_advance_stage = false;
        room_goto(romGame);
    }
    if (ticks == 75) {
        scrHMGameplayLane107();
        hm_savewalk_x119 = player.x;
        hm_savewalk_hold119 = true;
        scrHMGameplayCheck(game_get_speed(gamespeed_fps) == hm_savewalk_to119,
            "regeneration keeps the destination frame rate");
    }
    if (ticks == 101) {
        hm_savewalk_hold119 = false;
        var _distance = player.x - hm_savewalk_x119;
        scrHMGameplayCheck(_distance > 50 && abs(_distance / hm_savewalk_first119 - 1) < 0.12,
            "measured analog travel stays within normal callback-rate variation after continue");
        show_debug_message("HARDMODE SAVEWALK119 " + json_stringify({from:hm_savewalk_from119,to:hm_savewalk_to119,
            cap:hm_savewalk_cap119,before:hm_savewalk_first119,after:_distance,legacy:mode=="savewalk119legacy"}));
    }
}

function scrHMGameplayCrystalAura119() {
    if (ticks == 20) {
        scrHMGameplayLane107();
        scrHMGameplayNoReplacement1115();
        with (Curse) instance_destroy(id, false);
        var _extra = hm_arkintide_mod_gml_hm_extra_spawn("cursedcrystal", player.x + 140, player.y);
        var _normal = hm_arkintide_mod_gml_hm_extra_spawn("crystal", player.x + 270, player.y);
        scrHMGameplayCheck(instance_exists(_extra) && instance_exists(_normal),
            "two real extra crystal variants enter the cleared non-cursed test stage");
        _extra.speed = 0;
        _normal.speed = 0;
        aura_crystal119 = _extra;
        aura_normal119 = _normal;
    }
    if (ticks == 25) {
        scrHMGameplayCheck(instance_exists(aura_crystal119) && instance_exists(aura_normal119),
            "both extra boss variants are still alive");
        var _cursed = aura_crystal119, _normal = aura_normal119;
        var _cursed_count = 0, _normal_count = 0, _sparkles = 0;
        with (Curse) {
            if (point_distance(x, y, _cursed.x, _cursed.y) <= 64) {
                _cursed_count += 1;
                if (sprite_index == sprCaveSparkle) _sparkles += 1;
            }
            if (point_distance(x, y, _normal.x, _normal.y) <= 64) _normal_count += 1;
        }
        show_debug_message("HARDMODE CURSE AURA119 " + json_stringify({cursed:_cursed_count,ordinary:_normal_count,sparkles:_sparkles}));
        scrHMGameplayCheck(_cursed_count > 0 && _sparkles > 0 && _normal_count == 0,
            "the cursed extra emits the original Curse and sparkle particles while the ordinary variant does not");
    }
}


function scrHMGameplayB25Sync120() {
    scrHMGameplayCheck(scrHMPalaceGuardianCandidate120(.299) && !scrHMPalaceGuardianCandidate120(.3) && !scrHMPalaceGuardianCandidate120(.301),
        "Palace Crown Guardians have no count cap and use the 30 percent candidate roll");
    scrHMGameplayCheck(scrHMCavesCurseChance118(15)==.75 && scrHMCavesCurseChance118(16)==.8
        && scrHMCavesCurseChance118(40)==.8,
        "cursed caves entry chance caps at 80 percent");
}

function scrHMThroneMaggotRadiation120() {
    return scrHMThroneTwoAlive120()?10:0;
}
