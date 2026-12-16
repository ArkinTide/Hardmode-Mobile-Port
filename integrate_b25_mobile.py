from pathlib import Path
import re, json, zipfile
from register_native import ROOT, PROJECT, register_script, write

def save(path, text):
    if path.startswith("project/"):
        write(path[len("project/"):], text)
        return
    target = ROOT / path
    original = ROOT / "integration-before-b25" / path
    if target.exists() and not original.exists():
        original.parent.mkdir(parents=True, exist_ok=True)
        original.write_bytes(target.read_bytes())
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(text, encoding="utf8")

def change(path, before, after):
    source = (ROOT / path).read_text(encoding="utf8")
    if after in source:
        return False
    assert source.count(before) == 1, (path, before[:90], source.count(before))
    save(path, source.replace(before, after, 1))
    return True

def remove_hyper_crystal_split():
    path = ROOT / "generated/enemies_mod_gml.gml"
    source = path.read_text(encoding="utf8")
    start_token = "if ((((hp < (max_hp / 2)) and (wantdist != 25))"
    start = source.find(start_token)
    if start < 0:
        assert "hlfhp" not in source, "Unexpected residual crystal split state"
        return
    assert start >= 0, "Expected the b24 half-health split block"
    end_token = "if ((fastspin > 0))"
    end = source.find(end_token, start)
    assert end > start and "hlfhp = 1;" in source[start:end], "Unexpected split block"
    source = source[:start] + source[end:]
    save("generated/enemies_mod_gml.gml", source)
    active = (PROJECT / "scripts/scrHMCompiled_enemies_mod_gml/scrHMCompiled_enemies_mod_gml.gml").read_text(encoding="utf8")
    assert "hlfhp" not in active, "Mobile runtime still contains Hyper Crystal split state"

def remove_distant_throne_floor_prune():
    for path in ("generated/maincode_mod_gml.gml",
                 "project/scripts/scrHMCompiled_maincode_mod_gml/scrHMCompiled_maincode_mod_gml.gml"):
        source = (ROOT / path).read_text(encoding="utf8")
        target = source.find("if ((distance_to_object(Player) > 300)) {")
        starts = list(re.finditer(r"\{ var __hm_with\d+ = scrHMInstances\(Floor\), __hm_break\d+=false;", source[:target])) if target >= 0 else []
        start = starts[-1] if starts else None
        if not start:
            assert "distance_to_object(Player) > 300" not in source, path
            continue
        end = re.search(r"if\(__hm_break\d+\) break;\n\}\}", source[start.start():])
        assert end and "distance_to_object(Player) > 300" in source[start.start():start.start()+end.end()], path
        stop = start.start()+end.end()
        save(path, source[:start.start()]+source[stop:])

def install_radiation_index():
    path = ROOT / "native/sync1103_performance.gml"
    source = path.read_text(encoding="utf8")
    old_start = source.index("function scrHMRadiationFlat1103() {")
    marker = re.search(r"\r?\n}\r?\n", source[old_start:])
    assert marker, "Cannot find the radiation function boundary"
    old_end = old_start + marker.end()
    replacement = r'''function scrHMRadiationFlat1103() {
    var _count=instance_number(Rad);
    if(_count==0) return true;
    if(_count<16 || !variable_instance_exists(GameCont,"hm_native_controller_id")
        || !instance_exists(Player)) return false;
    var _owner=GameCont.hm_native_controller_id;
    if(!instance_exists(_owner)) return false;

    // Exclude pickups already within the player's collection radius before
    // building the pass-local floor grid. Enemy checks do not move these Rad.
    var _all=scrHMInstances(Rad),_eligible=[];
    var _minx=1000000000000000000000000000000,_miny=1000000000000000000000000000000;
    var _maxx=-1000000000000000000000000000000,_maxy=-1000000000000000000000000000000;
    for(var _i=0;_i<array_length(_all);++_i) {
        var _rad=_all[_i];
        if(!instance_exists(_rad)) continue;
        if(point_distance(_rad.x,_rad.y,Player.x,Player.y)<=32) continue;
        array_push(_eligible,_rad);
        var _gx=floor(_rad.x/64),_gy=floor(_rad.y/64);
        _minx=min(_minx,_gx);_maxx=max(_maxx,_gx);
        _miny=min(_miny,_gy);_maxy=max(_maxy,_gy);
    }
    var _rad_count=array_length(_eligible);
    if(_rad_count==0) return true;
    var _width=_maxx-_minx+1,_height=_maxy-_miny+1,_cells=_width*_height;
    if(_width<=0 || _height<=0 || _cells>65536 || _cells>max(256,_rad_count*8)) return false;

    // Cell-linked lists retain the original instance ordering. A Rad consumed
    // by an earlier enemy still links directly to the next item in its cell.
    var _heads=array_create(_cells,-1),_tails=array_create(_cells,-1);
    var _links=array_create(_rad_count,-1);
    for(var _i=0;_i<_rad_count;++_i) {
        var _rad=_eligible[_i];
        var _cell=floor(_rad.x/64)-_minx+(floor(_rad.y/64)-_miny)*_width;
        var _tail=_tails[_cell];
        if(_tail<0) _heads[_cell]=_i;
        else _links[_tail]=_i;
        _tails[_cell]=_i;
        _rad.hm_rad_order=_i;
    }
    var _skip_gold=scrHMTankNoRadiation1116();
    var _enemies=scrHMInstances(enemy);
    for(var _i=0;_i<array_length(_enemies);++_i) {
        var _source=_enemies[_i];
        if(!instance_exists(_source) || _source.team==3) continue;
        if(_skip_gold && _source.object_index==GoldSnowTank) continue;
        var _cursors=[];
        var _x0=max(0,floor((_source.x-32)/64)-_minx);
        var _x1=min(_width-1,floor((_source.x+32)/64)-_minx);
        var _y0=max(0,floor((_source.y-32)/64)-_miny);
        var _y1=min(_height-1,floor((_source.y+32)/64)-_miny);
        for(var _cy=_y0;_cy<=_y1;++_cy) for(var _cx=_x0;_cx<=_x1;++_cx) {
            var _head=_heads[_cx+_cy*_width];
            if(_head>=0) array_push(_cursors,_head);
        }
        var _cursor_count=array_length(_cursors);
        while(_cursor_count>0) {
            var _index=_rad_count,_selected=-1;
            for(var _j=0;_j<_cursor_count;++_j) {
                if(_cursors[_j]>=0 && _cursors[_j]<_index) {
                    _index=_cursors[_j];
                    _selected=_j;
                }
            }
            if(_selected<0) break;
            _cursors[_selected]=_links[_index];
            var _rad=_eligible[_index];
            if(!instance_exists(_rad)) continue;
            var _dx=_source.x-_rad.x,_dy=_source.y-_rad.y;
            if(_dx*_dx+_dy*_dy>1024) continue;
            if(point_distance(_rad.x,_rad.y,_source.x,_source.y)<32) {
                scrHMMotionAdd(point_direction(_rad.x,_rad.y,_source.x,_source.y),.5);
                if(place_meeting(_rad.x,_rad.y,_source)) {
                    instance_create(_rad.x,_rad.y,RadEat);
                    _source.raddrop+=1;
                    instance_destroy(_rad);
                }
            }
        }
    }
    return true;
}'''
    source = source[:old_start] + replacement + source[old_end:]
    save("native/sync1103_performance.gml", source)
    save("project/scripts/scrHMSync1103Performance/scrHMSync1103Performance.gml", source)

def install_snow_big_bandit_assets():
    archive = ROOT.parents[1] / "本地安装包/Hardmode-NTT-b25/Hardmode-NTT-b25.zip"
    asset_root = "hardmode/resources/Enemies/SnowBigBandit"
    project_file = PROJECT / "nuclearthronemobile.yyp"
    project = json.loads(project_file.read_text(encoding="utf8"))
    with zipfile.ZipFile(archive) as source_zip:
        entries = [name for name in source_zip.namelist()
                   if name.startswith("hardmode/resources/Enemies/SnowBigBandit/")
                   and name.lower().endswith(".png")]
        expected = {
            "sprSnowBigBanditIdle.png": (6, 32),
            "sprSnowBigBanditWalk.png": (8, 32),
            "sprSnowBigBanditFire.png": (2, 32),
            "sprSnowBigBanditTell.png": (2, 32),
            "sprSnowBigBanditDash.png": (2, 32),
            "sprSnowBigBanditStop.png": (2, 32),
            "sprSnowBigBanditHurt.png": (3, 32),
            "sprSnowBigBanditDead.png": (9, 48),
        }
        assert {Path(name).name for name in entries} == set(expected)
        for entry in entries:
            data = source_zip.read(entry)
            width, height = int.from_bytes(data[16:20], "big"), int.from_bytes(data[20:24], "big")
            _frames, _size = expected[Path(entry).name]
            assert width == _frames * _size and height == _size, (entry, width, height)
            relative = Path(entry).relative_to("hardmode/resources/Enemies/SnowBigBandit")
            destination = PROJECT / "datafiles" / asset_root / relative
            destination.parent.mkdir(parents=True, exist_ok=True)
            destination.write_bytes(data)
            included = {
                "$GMIncludedFile": "", "%Name": relative.name, "CopyToMask": -1,
                "filePath": "datafiles/" + asset_root, "name": relative.name,
                "resourceType": "GMIncludedFile", "resourceVersion": "2.0",
            }
            if not any(item.get("filePath") == included["filePath"]
                       and item.get("name") == included["name"]
                       for item in project["IncludedFiles"]):
                project["IncludedFiles"].append(included)
    write("nuclearthronemobile.yyp", json.dumps(project, ensure_ascii=False, indent=2) + "\n")

def install_snow_big_bandit_runtime():
    helper_path = ROOT / "native/sync1103_bosses.gml"
    helper = helper_path.read_text(encoding="utf8")
    if "function scrHMSnowBigBanditLoad120()" not in helper:
        helper += r'''

function scrHMSnowBigBanditLoad120() {
    var _module=global.hm_module_vars[$ "mod:arkintide"];
    var _sprites=_module[$ "hm_snow_big_bandit_sprites"]??[];
    if(array_length(_sprites)==8 && sprite_exists(_sprites[0])) return;
    var _root=scrProjectPath("hardmode/resources/Enemies/SnowBigBandit/");
    var _names=["Idle","Walk","Fire","Tell","Dash","Stop","Hurt","Dead"];
    var _frames=[6,8,2,2,2,2,3,9];
    _sprites=array_create(8,-1);
    for(var _i=0;_i<8;++_i)
        _sprites[_i]=sprite_add(_root+"sprSnowBigBandit"+_names[_i]+".png",_frames[_i],16,16);
    _module.hm_snow_big_bandit_sprites=_sprites;
}

function scrHMSnowBigBanditSkin120(_sprite) {
    var _sprites=global.hm_module_vars[$ "mod:arkintide"].hm_snow_big_bandit_sprites;
    switch(_sprite) {
        case sprBanditBossIdle:return _sprites[0];
        case sprBanditBossWalk:return _sprites[1];
        case sprBanditBossFire:return _sprites[2];
        case sprBanditBossTell:return _sprites[3];
        case sprBanditBossDash:return _sprites[4];
        case sprBanditBossStop:return _sprites[5];
        case sprBanditBossHurt:return _sprites[6];
        case sprBanditBossDead:return _sprites[7];
    }
    return _sprite;
}

function scrHMThroneRadialCleanup120() {
    if(!instance_exists(GameCont) || GameCont.area!=scrHMAreaResolve("throne")) return;
    var _floor=variable_instance_get(GameCont,"hm_followup_throne_bounds")??[];
    if(array_length(_floor)!=4 || !instance_exists(HMWorld)) return;
    var _camera=view_camera[0];
    var _left=_floor[0]-camera_get_view_width(_camera)*.5-64;
    var _right=_floor[2]+camera_get_view_width(_camera)*.5+64;
    var _top=_floor[1]-camera_get_view_height(_camera)*.5-64;
    var _bottom=_floor[3]+camera_get_view_height(_camera)*.5+64;
    with(GuardianBullet) if(variable_instance_exists(id,"hm_throne_radial_owner120")) {
        var _owner=hm_throne_radial_owner120;
        var _far=!instance_exists(_owner) || abs(x-_owner.x)>160 || abs(y-_owner.y)>160;
        var _leaving=(x<_left && hspeed<=0.0001) || (x>_right && hspeed>=-0.0001)
            || (y<_top && vspeed<=0.0001) || (y>_bottom && vspeed>=-0.0001);
        var _safe=team==hm_throne_radial_team120 && !(self[$ "deflected"]??false) && _far && _leaving;
        if(!_safe) hm_throne_radial_outside_since120=-1;
        else if(hm_throne_radial_outside_since120<0)
            hm_throne_radial_outside_since120=HMWorld.logic_serial;
        else if(HMWorld.logic_serial-hm_throne_radial_outside_since120>=90)
            instance_destroy(id,false);
    }
}
'''
        save("native/sync1103_bosses.gml", helper)
        save("project/scripts/scrHMSync1103Bosses/scrHMSync1103Bosses.gml", helper)

    world_path = "native/world.gml"
    world = (ROOT / world_path).read_text(encoding="utf8")
    load_marker = '    scrHMHook("init");'
    if "scrHMSnowBigBanditLoad120();" not in world:
        world = world.replace(load_marker, "    scrHMSnowBigBanditLoad120();\n" + load_marker, 1)
    world = world.replace(
        'scrHMHook("step");scrHMNativeBossHealth1103();',
        'scrHMHook("step");scrHMNativeBossHealth1103();scrHMThroneRadialCleanup120();')
    save(world_path, world)
    save("project/scripts/scrHMWorld/scrHMWorld.gml", world)

    # The stage 1-3 BanditBoss keeps its native AI and health. The skin is
    # selected at creation, and the existing drawer owns its alternate art.
    start = "function hm_arkintide_mod_gml_hm_stage_bandit_tick() {"
    end = "\n// Source arkintide.mod.gml:0; hm_stage_bandit_drawer_step"
    stage = r'''function hm_arkintide_mod_gml_hm_stage_bandit_tick() {
    if(GameCont.area!=scrHMAreaResolve(1) || GameCont.subarea!=3 || GameCont.loops<1) return;
    with(BanditBoss) {
        if(variable_instance_exists(id,"hm_stage_bandit_rolled")) continue;
        hm_stage_bandit_rolled=true;
        var _kind=GameCont.loops>=3
            ? choose("bandit","snowbandit","junglebandit")
            : choose("bandit","junglebandit");
        hm_stage_jungle=_kind=="junglebandit";
        if(_kind=="bandit") continue;
        hm_extra_kind=_kind;
        var _idle=_kind=="snowbandit"?scrHMSnowBigBanditSkin120(sprBanditBossIdle)
            :global.hm_module_vars[$ "mod:arkintide"].hm_extra_jungle_idle;
        spr_dead=_kind=="snowbandit"?scrHMSnowBigBanditSkin120(sprBanditBossDead)
            :global.hm_module_vars[$ "mod:arkintide"].hm_extra_jungle_dead;
        hitid=[_idle,"BIG BANDIT"];
        var _drawer=instance_create(x,y,CustomObject);
        with(_drawer) {
            creator=other;name="hm_stage_bandit_drawer";sprite_visible=false;
            depth=creator.depth;
            on_step=scrHMContentRef1100("mod","arkintide","hm_stage_bandit_drawer_step");
            on_draw=scrHMContentRef1100("mod","arkintide","hm_stage_bandit_draw");
        }
        image_alpha=0;
    }
}'''
    for path in ("native/compiled_arkintide1103.gml",
                 "project/scripts/scrHMCompiled_arkintide_mod_gml/scrHMCompiled_arkintide_mod_gml.gml"):
        source = (ROOT / path).read_text(encoding="utf8")
        if start in source:
            stop = source.index(end, source.index(start))
            save(path, source[:source.index(start)] + stage + source[stop:])

def sync_b25_actor_and_throne_changes():
    # Big Bird's revised base health is independent of the Loop bonus.
    change("generated/bosses_ravenboss_mod_gml.gml",
           "scrHMMaxHealthWrite(id, 250, \"=\");", "scrHMMaxHealthWrite(id, 210, \"=\");")

    # Match b25's extra-boss locations, preserving the old pools elsewhere.
    for path in ("native/compiled_arkintide1103.gml",
                 "project/scripts/scrHMCompiled_arkintide_mod_gml/scrHMCompiled_arkintide_mod_gml.gml"):
        change(path,
            'case 1:\n\ncase 219:\n\ncase 203:\nreturn ["bandit", "junglebandit", "bubble", "hunter"];',
            'case 1:\nreturn ["bandit", "junglebandit", "snowbandit", "bubble", "hunter"];\n;\ncase 219:\n\ncase 203:\nreturn ["bandit", "junglebandit", "bubble", "hunter"];')
        change(path,
            'case 215:\nreturn ["hunter", "bandit", "tech", "rogue", "dog"];',
            'case 215:\nreturn ["hunter", "snowbandit", "tech", "rogue", "dog"];')
        # Area 201 is the mobile Ice Caves route.
        marker = 'case 218:\nreturn ["bubble", "mom", "crystal", "turtle", "rat"];'
        if 'case 201:\nreturn ["snowbandit"];' not in (ROOT / path).read_text(encoding="utf8"):
            change(path, marker, 'case 201:\nreturn ["snowbandit"];\n;\n' + marker)
        change(path,
            'case "bandit":\n\ncase "junglebandit":\n_hml_native = BanditBoss;',
            'case "bandit":\n\ncase "junglebandit":\n\ncase "snowbandit":\n_hml_native = BanditBoss;')
        change(path,
            'if ((_hml__kind == "junglebandit")) {\nspr_dead = global.hm_module_vars[$ "mod:arkintide"].hm_extra_jungle_dead;\n}',
            'if ((_hml__kind == "junglebandit")) {\nspr_dead = global.hm_module_vars[$ "mod:arkintide"].hm_extra_jungle_dead;\n}\n'
            'if ((_hml__kind == "snowbandit")) {\n'
            'spr_dead = scrHMSnowBigBanditSkin120(sprBanditBossDead);\n'
            'hitid = [scrHMSnowBigBanditSkin120(sprBanditBossIdle), "BIG BANDIT"];\n}')
        change(path,
            'if (((_hml__kind == "bandit") || (_hml__kind == "junglebandit"))) {',
            'if ((((_hml__kind == "bandit") || (_hml__kind == "junglebandit")) || (_hml__kind == "snowbandit"))) {')
        change(path,
            'if (((_hml__kind == "bandit") || (_hml__kind == "junglebandit"))) {',
            'if ((((_hml__kind == "bandit") || (_hml__kind == "junglebandit")) || (_hml__kind == "snowbandit"))) {')
        skin_marker = 'function hm_arkintide_mod_gml_hm_extra_skin(_hml__sprite) {\n'
        if 'hm_extra_kind == "snowbandit"' not in (ROOT / path).read_text(encoding="utf8"):
            change(path, skin_marker,
                skin_marker + 'if (hm_extra_kind == "snowbandit") return scrHMSnowBigBanditSkin120(_hml__sprite);\n')
        # Snow extras use the same English bossbar title as ordinary Big Bandits.
    bossbar = "project/scripts/scrHMCompiled_hm_bossbar_mod_gml/scrHMCompiled_hm_bossbar_mod_gml.gml"
    change(bossbar,
        'case "bandit":\nreturn "BIG BANDIT";',
        'case "bandit":\n\ncase "snowbandit":\nreturn "BIG BANDIT";')

    # The desktop source sets 210 after reducing its 250 base. The mobile
    # port's established equivalent was 150, so preserve its scale at 110.
    mobile_bird = "project/scripts/scrHMCompiled_bosses_ravenboss_mod_gml/scrHMCompiled_bosses_ravenboss_mod_gml.gml"
    change(mobile_bird, "scrHMMaxHealthWrite(id, 150, \"=\");",
           "scrHMMaxHealthWrite(id, 110, \"=\");")
    for path in ("tests/sync1103_bosses.gml",
                 "project/scripts/scrHMGameplay1103Bosses/scrHMGameplay1103Bosses.gml"):
        change(path, "round(150*(1+_loop/20))", "round(110*(1+_loop/20))")
        change(path, '"normal Bird has 150 baseline before native scaling and one L1 bonus"',
                     '"normal Bird retains mobile scaling after the b25 40-point reduction"')
    progression_test = ROOT / "tests/progression118.gml"
    progression = progression_test.read_text(encoding="utf8")
    progression = progression.replace(
        "var _chance = [0, 5, 10, 15, 100, 100];\n        var _loops = [0, 1, 2, 3, 20, 40];",
        "var _chance = [0, 5, 10, 15, 80, 80, 80];\n        var _loops = [0, 1, 2, 3, 16, 20, 40];")
    assert "var _chance = [0, 5, 10, 15, 80, 80, 80];" in progression
    save("tests/progression118.gml", progression)

    # Stage rings remain in flight through the target area, then retire only
    # after leaving the arena in the same direction for three logic seconds.
    for path in ("generated/bosses_throne_mod_gml.gml",
                 "project/scripts/scrHMCompiled_bosses_throne_mod_gml/scrHMCompiled_bosses_throne_mod_gml.gml"):
        source = (ROOT / path).read_text(encoding="utf8")
        source = source.replace(
            '_hm.wait_ticks=max(0,1); _hm.pc=11; return;',
            '_hm.vars.__hm_throne_radial_elapsed120+=_hm.vars.__hm_throne_radial_wait120;\n'
            '_hm.wait_ticks=max(0,_hm.vars.__hm_throne_radial_wait120); _hm.pc=11; return;')
        source = source.replace(
            '_hm.vars.__hm_repeat7=round((15 + (15 * GameCont.loops))); _hm.pc=10;',
            '_hm.vars.__hm_throne_radial_duration120=15+15*GameCont.loops;\n'
            '_hm.vars.__hm_throne_radial_spacing120=GameCont.loops>0?2:1;\n'
            '_hm.vars.__hm_throne_radial_elapsed120=0;\n'
            '_hm.vars.__hm_repeat7=ceil(_hm.vars.__hm_throne_radial_duration120/_hm.vars.__hm_throne_radial_spacing120); _hm.pc=10;')
        if 'hm_throne_radial_owner120' not in source:
            source = source.replace(
                'team = __hm_other11.team;\n}',
                'team = __hm_other11.team;\n'
                'hm_throne_radial_owner120=__hm_other11.id;\n'
                'hm_throne_radial_team120=__hm_other11.team;\n'
                'hm_throne_radial_outside_since120=-1;\n}', 1)
        source = source.replace(
            '_hm.vars.__hm_throne_radial_elapsed120+=_hm.vars.__hm_throne_radial_wait120;\n'
            '_hm.wait_ticks=max(0,_hm.vars.__hm_throne_radial_wait120); _hm.pc=11; return;',
            '_hm.vars.__hm_throne_radial_wait120=min(_hm.vars.__hm_throne_radial_spacing120,\n'
            '_hm.vars.__hm_throne_radial_duration120-_hm.vars.__hm_throne_radial_elapsed120);\n'
            '_hm.vars.__hm_throne_radial_elapsed120+=_hm.vars.__hm_throne_radial_wait120;\n'
            '_hm.wait_ticks=max(0,_hm.vars.__hm_throne_radial_wait120); _hm.pc=11; return;')
        save(path, source)

    # The game bullet's original blue projectile class preserves the gun's
    # spread and velocity while using IDPD hit art.
    alarm = PROJECT / "objects/GoldSnowTank/Alarm_2.gml"
    source = alarm.read_text(encoding="utf8")
    source = source.replace("instance_create(x, y, EnemyBullet4)", "instance_create(x, y, IDPDBullet)")
    assert source.count("instance_create(x, y, IDPDBullet)") == 2
    write("objects/GoldSnowTank/Alarm_2.gml", source)

def main():
    # Keep the same 1-in-3 Loop 1+ Palace pool entry, remove all count limits,
    # and give each selected Crown Guardian a 30 percent spawn chance.
    for path in ("native/compiled_arkintide1103.gml",
                 "project/scripts/scrHMCompiled_arkintide_mod_gml/scrHMCompiled_arkintide_mod_gml.gml"):
        change(path,
            "if(_hml__region==7 && GameCont.loops>=3) array_push(_hml_pool,CrownGuardian);",
            "if(_hml__region==7 && GameCont.loops>=1) array_push(_hml_pool,CrownGuardian);")
        change(path,
            "var _hml_kind = _hml_pool[irandom((array_length(_hml_pool) - 1))];",
            "var _hml_kind = _hml_pool[irandom((array_length(_hml_pool) - 1))];\n"
            "if ((_hml__region == 7) && (_hml_kind == CrownGuardian)\n"
            "    && !scrHMPalaceGuardianCandidate120(random(1)))\n"
            "    _hml_kind = _hml_pool[irandom((array_length(_hml_pool) - 2))];")

    # Compile the candidate gate as a native mobile helper, called only after
    # a Palace floor has already selected the Crown Guardian pool entry.
    progression = ROOT / "native/progression118.gml"
    source = progression.read_text(encoding="utf8")
    if "function scrHMPalaceGuardianCandidate120(" not in source:
        source += "\n\nfunction scrHMPalaceGuardianCandidate120(_roll) {\n    return _roll < .3;\n}\n"
        save("native/progression118.gml", source)
    project_progression = PROJECT / "scripts/scrHMProgression118/scrHMProgression118.gml"
    psource = project_progression.read_text(encoding="utf8")
    helper = "\nfunction scrHMPalaceGuardianCandidate120(_roll) {\n    return _roll < .3;\n}\n"
    if "function scrHMPalaceGuardianCandidate120(" not in psource:
        save("project/scripts/scrHMProgression118/scrHMProgression118.gml", psource.rstrip() + helper)

    for path in ("native/progression118.gml",
                 "project/scripts/scrHMProgression118/scrHMProgression118.gml"):
        change(path, "return clamp(_loops * 0.05, 0, 1);",
                     "return clamp(_loops * 0.05, 0, .8);")

    # Update the compiled source of the same production route rule.
    for path in ("project/scripts/scrHMProgression118/scrHMProgression118.gml",):
        change(path, "return clamp(_loops * 0.05, 0, 1);",
                     "return clamp(_loops * 0.05, 0, .8);")

    remove_distant_throne_floor_prune()
    remove_hyper_crystal_split()
    install_radiation_index()
    install_snow_big_bandit_assets()
    install_snow_big_bandit_runtime()
    sync_b25_actor_and_throne_changes()

    # Extend parity fixtures with a 264-drop dense cluster; test only existing
    # production output equality and RNG continuity.
    tests = ROOT / "tests/sync1103_performance.gml"
    test_source = tests.read_text(encoding="utf8")
    test_source = test_source.replace(
        "(_layout==3?0:32)",
        "(_layout==3?0:(_layout==5?264:32))")
    test_source = test_source.replace(
        "for(var _layout=0;_layout<5;++_layout)",
        "for(var _layout=0;_layout<6;++_layout)")
    test_source = test_source.replace(
        "(_layout==0 || _layout==3)",
        "(_layout==0 || _layout==3 || _layout==5)")
    assert "layout==5?264" in test_source and "for(var _layout=0;_layout<6" in test_source
    save("tests/sync1103_performance.gml", test_source)

    gameplay = PROJECT / "scripts/scrHMGameplayProgression118/scrHMGameplayProgression118.gml"
    current = gameplay.read_text(encoding="utf8")
    current = current.replace(
        "var _chance = [0, 5, 10, 15, 100, 100];\n        var _loops = [0, 1, 2, 3, 20, 40];",
        "var _chance = [0, 5, 10, 15, 80, 80, 80];\n        var _loops = [0, 1, 2, 3, 16, 20, 40];")
    assert "var _chance = [0, 5, 10, 15, 80, 80, 80];" in current
    if "scrHMGameplayB25Sync120();" not in current:
        current = current.replace(
            'function scrHMGameplayProgression118() {\n',
            'function scrHMGameplayProgression118() {\n    if (mode == "b25sync120") scrHMGameplayB25Sync120();\n')
    if "function scrHMGameplayB25Sync120()" not in current:
        current += '\n\nfunction scrHMGameplayB25Sync120() {\n'
        current += '    scrHMGameplayCheck(scrHMPalaceGuardianCandidate120(.2999999999999999)'
        current += ' && !scrHMPalaceGuardianCandidate120(.3),\n'
        current += '        "Palace Crown Guardians have no count cap and use the 30 percent candidate roll");\n'
        current += '    scrHMGameplayCheck(abs(scrHMCavesCurseChance118(16)-.8)<.000001\n'
        current += '        && abs(scrHMCavesCurseChance118(40)-.8)<.000001,\n'
        current += '        "cursed caves entry chance caps at 80 percent");\n'
        current += '}\n'
    save("project/scripts/scrHMGameplayProgression118/scrHMGameplayProgression118.gml", current)

    perf_test = ROOT / "tests/sync1103_performance.gml"
    perf_source = perf_test.read_text(encoding="utf8")
    old_count = "(_layout==3?0:32)"
    new_count = "(_layout==3?0:(_layout==5?264:32))"
    if new_count not in perf_source:
        assert perf_source.count(old_count) == 1
        perf_source = perf_source.replace(old_count, new_count, 1)
    old_range = "for(var _layout=0;_layout<5;++_layout)"
    new_range = "for(var _layout=0;_layout<6;++_layout)"
    if new_range not in perf_source:
        assert perf_source.count(old_range) == 1
        perf_source = perf_source.replace(old_range, new_range, 1)
    old_used = "(_layout==0 || _layout==3)"
    new_used = "(_layout==0 || _layout==3 || _layout==5)"
    if new_used not in perf_source:
        assert perf_source.count(old_used) == 1
        perf_source = perf_source.replace(old_used, new_used, 1)
    save("tests/sync1103_performance.gml", perf_source)

    # The desktop b25 reference no longer includes the old hardcoded deletion.
    for path in ("generated/maincode_mod_gml.gml",
                 "project/scripts/scrHMCompiled_maincode_mod_gml/scrHMCompiled_maincode_mod_gml.gml"):
        source = (ROOT / path).read_text(encoding="utf8")
        assert "distance_to_object(Player) > 300" not in source, path
    active = (PROJECT / "scripts/scrHMCompiled_enemies_mod_gml/scrHMCompiled_enemies_mod_gml.gml").read_text(encoding="utf8")
    assert "hlfhp" not in active
    print("Applied mobile b25 sync: 30% Palace candidate/no count cap; 80% cursed-cave cap;"
          " split removal aligned; 7-5 floor prune removed; snow Big Bandit,"
          " Big Bird health, Gold Tank rounds, Throne radial timing and dense-radiation parity updated.")
    print("HQ walls retain their original breakable event path; no added invulnerability code was present.")

if __name__ == "__main__":
    main()

