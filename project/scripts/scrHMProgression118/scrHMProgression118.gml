function scrHMCavesCurseChance118(_loops) {
    return clamp(_loops * 0.05, 0, .8);
}

function scrHMCavesEntrance118() {
    var _caves = scrHMAreaResolve("caves");
    if ((area != _caves && area != area_caves) || subarea != 1 || loops <= 0
        || lastarea == _caves || lastarea == area_caves || lastarea == area_vault
        || lastarea==scrHMAreaResolve("cavesinv") || lastarea==area_cursed_caves || !instance_exists(Player)
        || (self[$ "hm_debug_pending"] ?? false) || (self[$ "hm_caves_waypoint118"] ?? -1) == waypoints) return;

    hm_caves_waypoint118 = waypoints;
    var _chance = scrHMCavesCurseChance118(loops);
    var _forced=false;
    with(Player) if(curse || bcurse) {_forced=true;break;}
    if (_forced || rng_float(RNGStates.Generation, 1) < _chance)
        area = scrHMAreaResolve("cavesinv");
}

function scrHMClearExemptCount118() {
    var _count = 0;
    with (Raven) if (self[$ "hm_clear_exempt118"] ?? false) _count++;
    with (RavenFly) if (self[$ "hm_clear_exempt118"] ?? false) _count++;
    with (Freak) if (self[$ "hm_clear_exempt118"] ?? false) _count++;
    with (PopoFreak) if (self[$ "hm_clear_exempt118"] ?? false) _count++;
    return _count;
}

function scrHMHQSize118(_base, _loops) {
    return _base + 6 * clamp(_loops, 0, 3);
}

function scrHMHQSpawnPositions118(_count) {
    var _positions = [];
    if (!instance_exists(Player)) return _positions;
    var _origin = instance_find(Player, 0), _floors = [];
    with (Floor) {
        var _xx = bbox_center_x, _yy = bbox_center_y;
        if (collision_rectangle(_xx - 12, _yy - 12, _xx + 12, _yy + 12, [Wall, InvisiWall], false, false) != noone)
            continue;
        array_push(_floors, {x: _xx, y: _yy, score: sqr(_xx - _origin.x) + sqr(_yy - _origin.y)});
    }
    array_sort(_floors, function(_a, _b) { return _b.score - _a.score; });
    for (var _spacing = 64; _spacing >= 16 && array_length(_positions) < _count; _spacing -= 16) {
        for (var _n = 0; _n < array_length(_floors) && array_length(_positions) < _count; ++_n) {
            var _site = _floors[_n], _free = true;
            for (var _m = 0; _m < array_length(_positions); ++_m) {
                var _other = _positions[_m];
                if (point_distance(_site.x, _site.y, _other.x, _other.y) < _spacing) {
                    _free = false;
                    break;
                }
            }
            if (_free) array_push(_positions, _site);
        }
    }
    if (array_length(_positions) == 0) {
        var _fallback = instance_furthest(_origin.x, _origin.y, Floor);
        if (instance_exists(_fallback)) array_push(_positions, {x: (_fallback.bbox_left + _fallback.bbox_right) * .5, y: (_fallback.bbox_top + _fallback.bbox_bottom) * .5});
    }
    return _positions;
}

function scrHMHQPopulateTanks118() {
    if (!scrHMEnabled() || !instance_exists(Player) || (variable_instance_get(GameCont, "hm_hq_tank_waypoint118") ?? -1) == GameCont.waypoints) return;
    GameCont.hm_hq_tank_waypoint118 = GameCont.waypoints;
    var _boss = GameCont.subarea == 3;
    if (!_boss) return;
    var _count = scrHMLoopBossCount110();
    var _sites = scrHMHQSpawnPositions118(_count);
    if (array_length(_sites) == 0) return;

    var _player = instance_find(Player, 0), _queued = 0;
    for (var _n = 0; _n < _count; ++_n) {
        // Extremely high loops can exhaust distinct floor cells. Preserve the
        // requested count by reusing validated arena sites in that case.
        var _site = _sites[_n mod array_length(_sites)];
        var _portal = scrHMTankPortal108(_site.x, _site.y, point_direction(_site.x, _site.y, _player.x, _player.y));
        if (!instance_exists(_portal)) continue;
        _portal.hm_hq_tank_entrance118 = true;
        _portal.hm_hq_tank_boss118 = _boss;
        _queued++;
    }
    if (_boss && _queued > 0) scrHMBossGroupReserve115("hqtank", _queued);
}

function scrHMHQPendingTank118(_boss_only = false) {
    var _pending = false;
    with (VanSpawn) {
        if (!(self[$ "hm_hq_tank_entrance118"] ?? false) || (self[$ "hm_hq_tank_delivered118"] ?? false)) continue;
        if (_boss_only && !(self[$ "hm_hq_tank_boss118"] ?? false)) continue;
        _pending = true;
        break;
    }
    return _pending;
}

function scrHMHQTankArrive118(_tank) {
    if (!(self[$ "hm_hq_tank_entrance118"] ?? false)) return;
    hm_hq_tank_delivered118 = true;
    if (!(self[$ "hm_hq_tank_boss118"] ?? false) || !instance_exists(_tank)) return;

    _tank.hm_hq_tank_boss118 = true;
    _tank.hm_boss_kind115 = "hqtank";
    with (_tank) {
        scrHMBossHealth1103();
        hm_hq_tank_unit_at118 = 240;
        hm_hq_tank_van_at118 = 1080;
        scrHMBossGroupPresentation115("IDPD TANK", mskNone, sprBigPortrait, mskNone, id, scrHMHQTanksPortraitOffset119(view_height));
    }
}

function scrHMHQTanksCombatTick118() {
    if (hp <= 0 || !instance_exists(Player) || instance_exists(Portal)) return;
    var _group = scrHMBossGroups115()[$ "hqtank"];
    if (is_undefined(_group) || !_group.entry_done) return;
    if (--hm_hq_tank_unit_at118 <= 0) {
        hm_hq_tank_unit_at118 = 240;
        var _site = scrHMHQUnitFloor118(x, y);
        if (instance_exists(_site)) scrHMHQUnitPortal118((_site.bbox_left + _site.bbox_right) * .5, (_site.bbox_top + _site.bbox_bottom) * .5);
    }
    if (--hm_hq_tank_van_at118 <= 0) {
        hm_hq_tank_van_at118 = 1080;
        var _van_portal = instance_create(x, y, VanSpawn);
        if (instance_exists(_van_portal)) _van_portal.hm_hq_van118 = true;
    }
}

function scrHMHQUnitFloor118(_x, _y) {
    var _angle = rng_float(RNGStates.Popo, 360);
    var _site = instance_nearest(_x + lengthdir_x(96, _angle), _y + lengthdir_y(96, _angle), Floor);
    if (!instance_exists(_site) || position_meeting((_site.bbox_left + _site.bbox_right) * .5, (_site.bbox_top + _site.bbox_bottom) * .5, Wall))
        _site = instance_furthest(_x, _y, Floor);
    return _site;
}

function scrHMHQUnitPortal118(_x, _y) {
    global.hm_hq_unit_pending118 = true;
    var _spawn = instance_create(_x, _y, IDPDSpawn);
    global.hm_hq_unit_pending118 = false;
    return _spawn;
}

function scrHMHQUnitPortalCreate118() {
    if (!scrHMEnabled() || !variable_global_exists("hm_hq_unit_pending118") || !global.hm_hq_unit_pending118) return false;
    hm_hq_unit118 = true;
    elite = false;
    image_speed = 0.4 * timescale;
    alarm[0] = 40;
    snd_play(sndIDPDPortalSpawn);
    return true;
}

function scrHMHQUnitPortalOpen118() {
    if (!(self[$ "hm_hq_unit118"] ?? false)) return false;
    instance_create(x - 5, y, rng_choose(RNGStates.Popo, Grunt, Inspector, Shielder));
    instance_create(x + 5, y, rng_choose(RNGStates.Popo, EliteGrunt, EliteInspector, EliteShielder));
    return true;
}

function scrHMHQTanksPortraitOffset119(_h) {
    // The HQ name splat extends 30 px below its origin. Leave it a safe edge.
    return min(_h * 0.37, _h * 0.5 - 32);
}

function scrHMHQTanksPortraitLayout119(_x, _w, _h) {
    // Match the visible character height of the Messenger at native scale.
    var _reference = 1 + sprite_get_bbox_bottom(sprHMMessengerPortrait1103)
        - sprite_get_bbox_top(sprHMMessengerPortrait1103);
    var _title_y = _h * 0.4 + scrHMHQTanksPortraitOffset119(_h);
    var _bottom = min(_h * 0.72, _title_y - 8);
    var _height = min(_reference, max(1, _bottom - _h * 0.04));
    var _scale = min(_height / 158, _w * 0.52 / 144);
    return {left: _x - 72 * _scale, top: _bottom - 158 * _scale, scale: _scale};
}

function scrHMHQTanksPortraitDraw118(_x) {
    // Use the same Robot B frame and complete alpha bounds as character select.
    var _frame = scr_race_get_skin_subimage(Race.Robot, SkinLetter.B);
    var _layout = scrHMHQTanksPortraitLayout119(_x, view_width, view_height);
    draw_sprite_part_ext(sprBigPortrait, _frame, 64, 42, 144, 158,
        _layout.left, _layout.top, _layout.scale, _layout.scale, c_white, 1);
}

function scrHMHQSideB119(_area, _sub) {
    // HQ-4 exits custom area 206 into native HQ. Arena generation labels
    // the initially requested subarea 3 as HQ-5.
    return (_area == scrHMAreaResolve("HQ") && (_sub == 4 || _sub == 5))
        || (_area == area_hq && (_sub == 3 || _sub == 5));
}

function scrHMHQMusicTrack119() {
    if (scrHMHQSideB119(GameCont.area, GameCont.subarea)) return mus106b;
    var _track = mus106;
    with (Player) if (race == Race.Rogue) {
        _track = mus106b;
        break;
    }
    return _track;
}
function scrHMPalaceGuardianCandidate120(_roll) {
    return _roll < .3;
}
