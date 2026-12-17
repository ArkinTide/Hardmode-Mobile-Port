// Registration stays stable across toggles. Only effective loadouts and drops
// change, while stored weapon IDs and persistent module keys retain ownership.
function scrHMIGotGunzEnabled121() {
    return !instance_exists(UberCont) || (UberCont.opt_hm_igotgunz ?? true);
}

function scrHMIGotGunzWeaponKey121(_weapon) {
    if (!variable_global_exists("hm_weapon_keys")) return "";
    return global.hm_weapon_keys[$ string(_weapon)] ?? "";
}

function scrHMIGotGunzWeaponId121(_key) {
    if (!variable_global_exists("hm_weapon_ids") || is_undefined(_key)) return undefined;
    var _id = global.hm_weapon_ids[$ string(_key)] ?? undefined;
    if (!is_undefined(_id)) return _id;
    var _name = string(_key);
    if (string_pos("weapon:igotgunz/", _name) == 1) {
        _name = string_delete(_name, 1, 16);
    }
    _id = global.hm_weapon_ids[$ _name] ?? undefined;
    if (!is_undefined(_id)) return _id;
    return global.hm_weapon_ids[$ "igotgunz/" + _name] ?? undefined;
}

function scrHMIGotGunzWeapon121(_weapon) {
    return string_pos("weapon:igotgunz/", scrHMIGotGunzWeaponKey121(_weapon)) == 1;
}

function scrHMIGotGunzLoadout121(_weapon) {
    if (!scrHMIGotGunzEnabled121() && scrHMIGotGunzWeapon121(_weapon)) return wep_golden_revolver;
    return _weapon;
}

function scrHMIGotGunzApplyPlayer121() {
    if (!instance_exists(HMWorld)) return;
    var _enabled = scrHMIGotGunzEnabled121();
    if (!_enabled) {
        if (scrHMIGotGunzWeapon121(wep)) {
            hm_igotgunz_saved_primary121 = wep;
            hm_igotgunz_fallback_primary121 = true;
            wep = wep_golden_revolver;
        }
        else if ((self[$ "hm_igotgunz_fallback_primary121"] ?? false) && wep != wep_golden_revolver) {
            hm_igotgunz_fallback_primary121 = false;
        }
        if (scrHMIGotGunzWeapon121(bwep)) {
            hm_igotgunz_saved_secondary121 = bwep;
            hm_igotgunz_fallback_secondary121 = true;
            bwep = wep_golden_revolver;
        }
        else if ((self[$ "hm_igotgunz_fallback_secondary121"] ?? false) && bwep != wep_golden_revolver) {
            hm_igotgunz_fallback_secondary121 = false;
        }
        return;
    }
    if ((self[$ "hm_igotgunz_fallback_primary121"] ?? false) && wep == wep_golden_revolver) {
        wep = self[$ "hm_igotgunz_saved_primary121"] ?? wep;
        hm_igotgunz_fallback_primary121 = false;
    }
    if ((self[$ "hm_igotgunz_fallback_secondary121"] ?? false) && bwep == wep_golden_revolver) {
        bwep = self[$ "hm_igotgunz_saved_secondary121"] ?? bwep;
        hm_igotgunz_fallback_secondary121 = false;
    }
}

function scrHMIGotGunzRemember121(_section, _race, _weapon) {
    var _save_key = "hm_" + _section,
        _existing = save_get_value(_save_key, _race, "");
    if (!scrHMIGotGunzEnabled121() && _weapon == wep_golden_revolver
        && string_pos("weapon:igotgunz/", _existing) == 1) return;
    var _key = scrHMIGotGunzWeapon121(_weapon) ? scrHMIGotGunzWeaponKey121(_weapon) : "";
    save_set_value(_save_key, _race, _key);
}

function scrHMIGotGunzRestore121(_section, _race, _weapon) {
    var _key = save_get_value("hm_" + _section, _race, "");
    if (string_pos("weapon:igotgunz/", _key) != 1) return _weapon;
    var _restored = scrHMIGotGunzWeaponId121(_key);
    return is_undefined(_restored) ? _weapon : _restored;
}

/// Keep visible save slots usable while IGOTGUNZ is disabled. The original
/// weapon remains in a private stable-name slot for restoration after re-enable.
function scrHMIGotGunzSyncSaved121() {
    if (!instance_exists(UberCont) || !variable_global_exists("hm_weapon_ids")) return;
    var _enabled = scrHMIGotGunzEnabled121();
    for (var _race = Race.Fish; _race < Race.NUM_ALL_RACE_TYPES; ++_race) {
        var _stored = UberCont.cwep[_race],
            _stored_key = save_get_value("hm_cwep", _race, ""),
            _start = save_get_value("cswep", _race, scrRaceGetStarterWeapon(_race)),
            _start_key = save_get_value("hm_cswep", _race, "");
        if (_stored_key == "" && scrHMIGotGunzWeapon121(_stored)) {
            _stored_key = scrHMIGotGunzWeaponKey121(_stored);
            save_set_value("hm_cwep", _race, _stored_key);
        }
        if (_start_key == "" && scrHMIGotGunzWeapon121(_start)) {
            _start_key = scrHMIGotGunzWeaponKey121(_start);
            save_set_value("hm_cswep", _race, _start_key);
        }
        if (_enabled) {
            var _stored_restored = scrHMIGotGunzRestore121("cwep", _race, _stored),
                _start_restored = scrHMIGotGunzRestore121("cswep", _race, _start);
            if (scrHMIGotGunzWeapon121(_stored_restored)) {
                UberCont.cwep[_race] = _stored_restored;
                save_set_value("cwep", _race, _stored_restored);
            }
            if (scrHMIGotGunzWeapon121(_start_restored)) {
                save_set_value("cswep", _race, _start_restored);
            }
        }
        else {
            if (string_pos("weapon:igotgunz/", _stored_key) == 1) {
                UberCont.cwep[_race] = wep_golden_revolver;
                save_set_value("cwep", _race, wep_golden_revolver);
            }
            if (string_pos("weapon:igotgunz/", _start_key) == 1) {
                save_set_value("cswep", _race, wep_golden_revolver);
            }
        }
        if (string_pos("weapon:igotgunz/", _start_key) == 1 && is_struct(my_player)
            && my_player.get_race() == _race && !scrGameIsEventRun()) {
            my_player.cwep = save_get_value("cswep", _race, _start);
        }
    }
}

function scrHMIGotGunzSprite121(_path, _frames, _x, _y) {
    if (is_mobile) _path = string_lower(_path);
    var _sprite = sprite_add(scrProjectPath("hardmode/igotgunz/" + _path), _frames, false, false, _x, _y);
    assert(sprite_exists(_sprite), "Missing IGOTGUNZ sprite " + _path);
    return _sprite;
}

function scrHMIGotGunzSpriteWeapon121(_path, _origin_x, _origin_y) {
    return scrHMIGotGunzSprite121(_path, 1, _origin_x, _origin_y);
}

function scrHMIGotGunzProjectileHit121(_target, _damage, _force = 0, _direction = undefined) {
    return scr_projectile_hit(_target, _damage, _force, _direction);
}

function scrHMIGotGunzShake121(_x, _y, _amount) {
    if (instance_exists(Player) && point_distance(_x, _y, Player.x, Player.y) <= max(view_width, view_height)) {
        scr_screenshake(_amount);
    }
}

/// Translate by stable module ID. Saves and lookups stay language-neutral.
function scrHMIGotGunzLabel121(_key, _tip, _fallback) {
    if (!scrHMChinese()) return _fallback;
    var _catalog = scrHMLocalizationCatalog();
    return _catalog[$ string_upper(_key) + (_tip ? ":TIP" : ":NAME")] ?? _fallback;
}

// v9 ships two ordinary weapon icons and a duplicate Smart Crossbow script.
// Use native creation so hit attribution, team, aim, and projectile speed match the carrier.
function scrHMHyperWrench122() {
    var _arms = scr_skill_get(mut_long_arms);
    scrHMSoundPitchVolume(sndWrench, 1.3, 1);
    scrHMWeaponPost(0, 4, 12);
    with (scr_projectile_create(x, y, Slash, gunangle, 4)) {
        scr_projectile_spread(1);
        damage = 12;
        scr_projectile_long_arms(_arms);
    }
    wepangle = -wepangle;
    scrHMMotionAdd(gunangle, 3.5);
}

function scrHMBurstPistol122() {
    scrHMWeaponPost(4, -1, 1);
    snd_play_gun(sndMachinegun);
    if (irandom(5) == 1) scrBulletShotShellFX(Shell);
    with (scr_projectile_create(x, y, Bullet1, gunangle, 16)) scr_projectile_spread(2);
}

function scrHMSplinterWaveGun122() {
    snd_play_gun(sndWaveGun);
    with (scr_damage_create(x, y, WaveBurst)) {
        hm_splinter_wave122 = true;
        event_perform(ev_alarm, 0);
    }
}
