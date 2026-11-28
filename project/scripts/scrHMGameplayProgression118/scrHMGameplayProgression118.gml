function scrHMGameplayProgression118() {
    if (mode == "progression118") scrHMGameplayHQTanks118();
    if (mode != "clear118") return;
    if (ticks == 20) {
        var _chance = [0, 5, 10, 15, 100, 100];
        var _loops = [0, 1, 2, 3, 20, 40];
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
