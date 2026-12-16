// Boss health UI belongs to GUI End, so walls, monsters and arena darkening
// cannot cover either the top HUD or the bars anchored above extra bosses.
function scrHMBossBarsOverlay1104() {
    if(!scrHMEnabled() || !instance_exists(GameCont) || !instance_exists(Player)) return;
    if(instance_exists(HMWorld.hm_portrait_active)) return;
    var _font=draw_get_font(),_color=draw_get_color(),_alpha=draw_get_alpha();
    var _ha=draw_get_halign(),_va=draw_get_valign();
    HMWorld.hm_native_top_rows122=0;
    scrHMBossBarsLocal1104();
    scrHMBossBarsTop1104();
    draw_set_font(_font);draw_set_color(_color);draw_set_alpha(_alpha);
    draw_set_halign(_ha);draw_set_valign(_va);
}

function scrHMHighStageBar122() {
    return max_hp>1000 && !(self[$ "hm_extra"]??false)
        && !(self[$ "hm_messenger_extra118"]??false) && hm_arkintide_mod_gml_hm_stage_boss_actor();
}
function scrHMBossTop1104() {
    if(scrHMExtraMessengerBar118()) return false;
    return (self[$ "hm_hq_tank_boss118"]??false) || name=="guardianboss"
        || hm_arkintide_mod_gml_hm_bossbar_top() || scrHMHighStageBar122();
}

function scrHMExtraMessengerBar118() {
    return (self[$ "hm_messenger_extra118"]??false)
        || ((self[$ "hm_extra"]??false) && (self[$ "hm_extra_kind"]??"")=="rogue");
}

function scrHMBossBarColor118() {
    if(scrHMExtraMessengerBar118()) return c_blue;
    if((self[$ "hm_extra_native"]??noone)==HyperCrystal)
        return scrHMCursedHyperCrystal118()?c_purple:c_orange;
    switch(self[$ "name"]??"") {
        case "guardianboss": return c_lime;
        case "GunGod": case "gungod": case "hm_yv_phase": return c_yellow;
        case "IDPDTank": case "rogueboss": case "roguefreak": return c_blue;
    }
    return c_red;
}

function scrHMBossWorldBar1104(_x,_y,_width,_title,_color,_hp,_maximum) {
    if(object_index!=CustomEnemy && object_index!=BigGenerator && scrHMHighStageBar122()) {
        var _row=HMWorld.hm_native_top_rows122;
        HMWorld.hm_native_top_rows122=_row+1;
        hm_hm_bossbar_mod_gml_hm_bossbar(view_width*.5,20+26*_row,160,_title,_color,_hp,_maximum);
        return;
    }
    hm_hm_bossbar_mod_gml_hm_bossbar(_x-view_xview,_y-view_yview,_width,_title,_color,_hp,_maximum);
}

function scrHMGuardianLayerRestore1104() {
    if(!is_undefined(self[$ "hm_guard_depth109"])) {
        if(depth==hm_guard_set109) depth=hm_guard_depth109;
        hm_guard_depth109=undefined;
    }
}

function scrHMGuardianLayerLift1104() {
    // Keep the lift until the effect ends. Restoring and reassigning depth
    // every frame forced two engine draw-list migrations for every bullet.
    if(!is_undefined(self[$ "hm_guard_depth109"]) && depth!=hm_guard_set109)
        hm_guard_depth109=undefined;
    if(depth>-9) {
        hm_guard_depth109=depth;depth=-9;hm_guard_set109=depth;
    }
}

function scrHMGuardianLayers1104() {
    if(!scrHMEnabled()) return;
    var _cached=self[$ "hm_guard_dark116"];
    var _dark=_cached??noone;
    if(is_undefined(_cached)) {
        _dark=noone;
        with(HMBinding) if(hm_code==scrHMScriptRef(hm_bosses_guardianboss_mod_gml_guardiandark_draw)) {_dark=id;break;}
        hm_guard_dark116=_dark;
    }
    var _active=instance_exists(_dark);
    if(!_active) {
        if(self[$ "hm_guard_layers109"]??false) {
            with(GameObject) scrHMGuardianLayerRestore1104();
            with(damagesource) scrHMGuardianLayerRestore1104();
        }
        hm_guard_layers109=false;return;
    }
    hm_guard_layers109=true;
    // Traverse actor families directly, never all terrain/decorations. Each
    // new source is lifted once; native movement and Draw events remain live.
    with(hitme) scrHMGuardianLayerLift1104();
    with(Pickup) scrHMGuardianLayerLift1104();
    with(Effect) scrHMGuardianLayerLift1104();
    with(CrystalShield) scrHMGuardianLayerLift1104();
    with(CrystalShieldDisappear) scrHMGuardianLayerLift1104();
    with(PortalStrike) scrHMGuardianLayerLift1104();
    with(BoltStick) scrHMGuardianLayerLift1104();
    with(damagesource) scrHMGuardianLayerLift1104();
}
