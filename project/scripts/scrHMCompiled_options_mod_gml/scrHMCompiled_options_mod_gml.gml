// Source options.mod.gml:0; __load (native content 1.1.0)
function hm_options_mod_gml___load() {
global.hm_module_vars[$ "mod:options"].intropan = "1";
;
global.hm_module_vars[$ "mod:options"].bossoutros = "1";
;
global.hm_module_vars[$ "mod:options"].rads = "1";
;
global.hm_module_vars[$ "mod:options"].weaponnames = "1";
;
global.hm_module_vars[$ "mod:options"].coopchests = "1";
;
global.hm_module_vars[$ "mod:options"].portals = "1";
;
global.hm_module_vars[$ "mod:options"].rogue = "1";
;
global.hm_module_vars[$ "mod:options"].flames = "1";
;
global.hm_module_vars[$ "mod:options"].playerboost = "1";
;
global.hm_module_vars[$ "mod:options"].throneballs = "1";
;
global.hm_module_vars[$ "mod:options"].ratrevive = "1";
;
global.hm_module_vars[$ "mod:options"].bossbars = "0";
;
global.hm_module_vars[$ "mod:options"].grillskills = "0";
;
global.hm_module_vars[$ "mod:options"].hm_settings_cooldown = 0;
;
global.hm_module_vars[$ "mod:options"].hm_settings_open = 0;
;
global.hm_module_vars[$ "mod:options"].hm_settings_fire = 0;
;
global.hm_module_vars[$ "mod:options"].hm_settings_row = 0;
;
global.hm_module_vars[$ "mod:options"].hm_settings_keys = array_create(5, 0);
;
hm_options_mod_gml_basicload();
;
if ((global.hm_module_vars[$ "mod:options"].weaponnames == "1")) {
{
scrHMWeaponSetName(81, "IDPD RIFLE");
scrHMWeaponSetName(46, "SWORD");
}
} else {
{
scrHMWeaponSetName(81, "ROGUE RIFLE");
scrHMWeaponSetName(46, "CHICKEN SWORD");
}
}
#macro savefile "hardsave.txt"
}

// Source options.mod.gml:23; game_start
function hm_options_mod_gml_game_start() {
    // Only explicit option changes write settings. Never persist startup defaults.
}

function scrHMSettingsRead123(_path) {
    if (!file_exists(_path)) return undefined;
    var _file=-1, _line="";
    try {
        _file=file_text_open_read(_path);
        if (_file<0) return undefined;
        _line=string_trim(file_text_read_string(_file));
        file_text_close(_file);
        _file=-1;
    } catch (_error) {
        if (_file>=0) file_text_close(_file);
        return undefined;
    }
    var _parts=string_split(_line,"*");
    if (array_length(_parts)<8 || array_length(_parts)>13) return undefined;
    for (var _i=0; _i<array_length(_parts); ++_i) {
        if (_parts[_i]!="0" && _parts[_i]!="1") return undefined;
    }
    return _line;
}

function scrHMSettingsWrite123(_path,_line) {
    var _tmp=_path+".tmp", _backup=_path+".bak", _file=-1;
    try {
        if (scrHMSettingsRead123(_path)==_line) return true;
        _file=file_text_open_write(_tmp);
        if (_file<0) return false;
        file_text_write_string(_file,_line);
        file_text_close(_file);
        _file=-1;
        if (scrHMSettingsRead123(_tmp)!=_line) return false;
        if (file_exists(_path)) {
            if (!is_undefined(scrHMSettingsRead123(_path))) {
                if (file_exists(_backup)) file_delete(_backup);
                file_rename(_path,_backup);
            } else file_delete(_path);
            if (file_exists(_path)) return false;
        }
        file_rename(_tmp,_path);
        if (scrHMSettingsRead123(_path)!=_line) return false;
        if (!file_exists(_backup)) file_copy(_path,_backup);
        return true;
    } catch (_error) {
        if (_file>=0) file_text_close(_file);
        return false;
    }
}

function hm_options_mod_gml_basicload() {
    // This runner reads local files synchronously. Waiting for an HMWorld tick
    // allowed the room transition to discard the pending settings task.
    var _root=game_directory, _path=scrHMPrivateFile(savefile);
    var _line=undefined;
    // If Android temporarily denied shared storage, replay the latest local edit
    // once access returns. Leave a manually edited public file alone otherwise.
    if(os_type==os_android && variable_global_exists("hm_private_settings123")
        && global.hm_private_settings123!=_root) {
        var _pending=global.hm_private_settings123+savefile+".pending";
        _line=scrHMSettingsRead123(_pending);
        if(!is_undefined(_line) && scrHMSettingsWrite123(_path,_line)) file_delete(_pending);
    }
    if(is_undefined(_line)) _line=scrHMSettingsRead123(_path);
    if (is_undefined(_line)) _line=scrHMSettingsRead123(_path+".tmp");
    if (is_undefined(_line)) _line=scrHMSettingsRead123(_path+".bak");
    if (is_undefined(_line) && variable_global_exists("hm_private_settings123")
        && global.hm_private_settings123!=_root) {
        _line=scrHMSettingsRead123(global.hm_private_settings123+savefile);
        if (is_undefined(_line)) _line=scrHMSettingsRead123(global.hm_private_settings123+savefile+".bak");
    }
    if (is_undefined(_line)) return false;
    var _keys=["intropan","bossoutros","rads","weaponnames","coopchests","portals","rogue","flames",
        "ratrevive","bossbars","grillskills","throneballs","playerboost"];
    var _fields=string_split(_line,"*"),_defaults=["1","1","1","1","1","1","1","1","1","0","0","1","1"];
    var _opts=global.hm_module_vars[$ "mod:options"];
    for (var _i=0; _i<array_length(_keys); ++_i)
        _opts[$ _keys[_i]]=(_i<array_length(_fields))?_fields[_i]:_defaults[_i];
    return true;
}

// Source options.mod.gml:0; basicsave (native content 1.1.0)
function hm_options_mod_gml_basicsave() {
var _hml__str = ((((((((((((((("" + string(global.hm_module_vars[$ "mod:options"].intropan)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossoutros)) + "*") + string(global.hm_module_vars[$ "mod:options"].rads)) + "*") + string(global.hm_module_vars[$ "mod:options"].weaponnames)) + "*") + string(global.hm_module_vars[$ "mod:options"].coopchests)) + "*") + string(global.hm_module_vars[$ "mod:options"].portals)) + "*") + string(global.hm_module_vars[$ "mod:options"].rogue)) + "*") + string(global.hm_module_vars[$ "mod:options"].flames));
;
_hml__str += ((((((((("*" + string(global.hm_module_vars[$ "mod:options"].ratrevive)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossbars)) + "*") + string(global.hm_module_vars[$ "mod:options"].grillskills)) + "*") + string(global.hm_module_vars[$ "mod:options"].throneballs)) + "*") + string(global.hm_module_vars[$ "mod:options"].playerboost));
;
var _ok=scrHMSettingsWrite123(scrHMPrivateFile(savefile),_hml__str);
if (os_type==os_android && variable_global_exists("hm_private_settings123")) {
    var _private=global.hm_private_settings123, _pending=_private+savefile+".pending";
    if (!directory_exists(_private)) directory_create(_private);
    if (_private==game_directory || !_ok) {
        if (scrHMSettingsWrite123(_pending,_hml__str)) _ok=true;
    } else if (file_exists(_pending)) file_delete(_pending);
    if (_private!=game_directory) {
        var _mirrored=scrHMSettingsWrite123(_private+savefile,_hml__str);
        _ok=_ok || _mirrored;
    }
}
if (!_ok) show_debug_message("Hardmode settings could not be saved");
;
}

// Source options.mod.gml:0; chat_command (native content 1.1.0)
function hm_options_mod_gml_chat_command() {
if ((argument0 == "playerboost")) {
{
if ((global.hm_module_vars[$ "mod:options"].playerboost == "1")) {
global.hm_module_vars[$ "mod:options"].playerboost = "0";
} else {
global.hm_module_vars[$ "mod:options"].playerboost = "1";
}
;
hm_options_mod_gml_basicsave();
;
return true;
;
}
}
if ((argument0 == "throneballs")) {
{
if ((global.hm_module_vars[$ "mod:options"].throneballs == "1")) {
global.hm_module_vars[$ "mod:options"].throneballs = "0";
} else {
global.hm_module_vars[$ "mod:options"].throneballs = "1";
}
;
hm_options_mod_gml_basicsave();
;
return true;
;
}
}
if (((argument0 == "bossbars") || (argument0 == "grillskills"))) {
{
if ((argument0 == "bossbars")) {
{
if ((global.hm_module_vars[$ "mod:options"].bossbars == "1")) {
global.hm_module_vars[$ "mod:options"].bossbars = "0";
} else {
global.hm_module_vars[$ "mod:options"].bossbars = "1";
}
;
}
} else {
{
if ((global.hm_module_vars[$ "mod:options"].grillskills == "1")) {
global.hm_module_vars[$ "mod:options"].grillskills = "0";
} else {
global.hm_module_vars[$ "mod:options"].grillskills = "1";
}
;
}
}
hm_options_mod_gml_basicsave();
;
return true;
;
}
}
if ((argument0 == "ratrevive")) {
{
if ((global.hm_module_vars[$ "mod:options"].ratrevive == "1")) {
{
global.hm_module_vars[$ "mod:options"].ratrevive = "0";
;
{ var __hm_with1 = scrHMMatching(Rat, "infected", 1), __hm_break3=false;
for (var __hm_index2=0; __hm_index2<array_length(__hm_with1); ++__hm_index2) {
if(instance_exists(__hm_with1[__hm_index2])) with (__hm_with1[__hm_index2]) {
{
hp -= 6;
;
infected = 0;
;
}
}
if(__hm_break3) break;
}}
}
} else {
global.hm_module_vars[$ "mod:options"].ratrevive = "1";
}
;
hm_options_mod_gml_basicsave();
;
scrHMTrace(("Rat revival: " + global.hm_module_vars[$ "mod:options"].ratrevive));
;
return true;
;
}
}
if ((argument0 == "intropan")) {
{
if ((global.hm_module_vars[$ "mod:options"].intropan == "1")) {
{
scrHMTrace("intropan disabled");
;
global.hm_module_vars[$ "mod:options"].intropan = "0";
;
}
} else {
if ((global.hm_module_vars[$ "mod:options"].intropan == "0")) {
{
scrHMTrace("intropan enabled");
;
global.hm_module_vars[$ "mod:options"].intropan = "1";
;
}
}
}
hm_options_mod_gml_basicsave();
;
var _hml__str = ((((((((((((("" + string(global.hm_module_vars[$ "mod:options"].intropan)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossoutros)) + "*") + string(global.hm_module_vars[$ "mod:options"].rads)) + "*") + string(global.hm_module_vars[$ "mod:options"].weaponnames)) + "*") + string(global.hm_module_vars[$ "mod:options"].coopchests)) + "*") + string(global.hm_module_vars[$ "mod:options"].portals)) + "*") + string(global.hm_module_vars[$ "mod:options"].rogue));
;
scrHMTrace(_hml__str);
;
return true;
;
}
}
if ((argument0 == "bossoutros")) {
{
if ((global.hm_module_vars[$ "mod:options"].bossoutros == "1")) {
{
scrHMTrace("bossoutros disabled");
;
global.hm_module_vars[$ "mod:options"].bossoutros = "0";
;
}
} else {
if ((global.hm_module_vars[$ "mod:options"].bossoutros == "0")) {
{
scrHMTrace("bossoutros enabled");
;
global.hm_module_vars[$ "mod:options"].bossoutros = "1";
;
}
}
}
hm_options_mod_gml_basicsave();
;
var _hml__str = ((((((((((((("" + string(global.hm_module_vars[$ "mod:options"].intropan)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossoutros)) + "*") + string(global.hm_module_vars[$ "mod:options"].rads)) + "*") + string(global.hm_module_vars[$ "mod:options"].weaponnames)) + "*") + string(global.hm_module_vars[$ "mod:options"].coopchests)) + "*") + string(global.hm_module_vars[$ "mod:options"].portals)) + "*") + string(global.hm_module_vars[$ "mod:options"].rogue));
;
scrHMTrace(_hml__str);
;
return true;
;
}
}
if ((argument0 == "rads")) {
{
if ((global.hm_module_vars[$ "mod:options"].rads == "1")) {
{
scrHMTrace("enemies will not absorb rads");
;
global.hm_module_vars[$ "mod:options"].rads = "0";
;
}
} else {
if ((global.hm_module_vars[$ "mod:options"].rads == "0")) {
{
scrHMTrace("enemies will absorb nearby rads (and drop them on death)");
;
global.hm_module_vars[$ "mod:options"].rads = "1";
;
}
}
}
hm_options_mod_gml_basicsave();
;
var _hml__str = ((((((((((((("" + string(global.hm_module_vars[$ "mod:options"].intropan)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossoutros)) + "*") + string(global.hm_module_vars[$ "mod:options"].rads)) + "*") + string(global.hm_module_vars[$ "mod:options"].weaponnames)) + "*") + string(global.hm_module_vars[$ "mod:options"].coopchests)) + "*") + string(global.hm_module_vars[$ "mod:options"].portals)) + "*") + string(global.hm_module_vars[$ "mod:options"].rogue));
;
scrHMTrace(_hml__str);
;
return true;
;
}
}
if ((argument0 == "weaponnames")) {
{
if ((global.hm_module_vars[$ "mod:options"].weaponnames == "1")) {
{
scrHMTrace("mutant weapon names restored (ie: CHICKEN SWORD)");
;
scrHMWeaponSetName(81, "ROGUE RIFLE");
scrHMWeaponSetName(46, "CHICKEN SWORD");
global.hm_module_vars[$ "mod:options"].weaponnames = "0";
;
}
} else {
if ((global.hm_module_vars[$ "mod:options"].weaponnames == "0")) {
{
scrHMTrace("some weapons are renamed (ie: CHICKEN SWORD is SWORD)");
;
scrHMWeaponSetName(81, "IDPD RIFLE");
scrHMWeaponSetName(46, "SWORD");
global.hm_module_vars[$ "mod:options"].weaponnames = "1";
;
}
}
}
scrHMTrace(global.hm_module_vars[$ "mod:options"].weaponnames);
hm_options_mod_gml_basicsave();
;
var _hml__str = ((((((((((((("" + string(global.hm_module_vars[$ "mod:options"].intropan)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossoutros)) + "*") + string(global.hm_module_vars[$ "mod:options"].rads)) + "*") + string(global.hm_module_vars[$ "mod:options"].weaponnames)) + "*") + string(global.hm_module_vars[$ "mod:options"].coopchests)) + "*") + string(global.hm_module_vars[$ "mod:options"].portals)) + "*") + string(global.hm_module_vars[$ "mod:options"].rogue));
;
scrHMTrace(_hml__str);
;
return true;
;
}
}
if ((argument0 == "coopchests")) {
{
if ((global.hm_module_vars[$ "mod:options"].coopchests == "1")) {
{
scrHMTrace("ammo chests will only spawn ammo for one player");
;
global.hm_module_vars[$ "mod:options"].coopchests = "0";
;
}
} else {
if ((global.hm_module_vars[$ "mod:options"].coopchests == "0")) {
{
scrHMTrace("ammo chests will spawn extra ammo for other players");
;
global.hm_module_vars[$ "mod:options"].coopchests = "1";
;
}
}
}
hm_options_mod_gml_basicsave();
;
var _hml__str = ((((((((((((("" + string(global.hm_module_vars[$ "mod:options"].intropan)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossoutros)) + "*") + string(global.hm_module_vars[$ "mod:options"].rads)) + "*") + string(global.hm_module_vars[$ "mod:options"].weaponnames)) + "*") + string(global.hm_module_vars[$ "mod:options"].coopchests)) + "*") + string(global.hm_module_vars[$ "mod:options"].portals)) + "*") + string(global.hm_module_vars[$ "mod:options"].rogue));
;
scrHMTrace(_hml__str);
;
return true;
;
}
}
if ((argument0 == "portals")) {
{
if ((global.hm_module_vars[$ "mod:options"].portals == "1")) {
{
scrHMTrace("disable new portal effects");
;
global.hm_module_vars[$ "mod:options"].portals = "0";
;
}
} else {
if ((global.hm_module_vars[$ "mod:options"].portals == "0")) {
{
scrHMTrace("fancy portals, waits for all alive players in Co op");
;
global.hm_module_vars[$ "mod:options"].portals = "1";
;
}
}
}
hm_options_mod_gml_basicsave();
;
var _hml__str = ((((((((((((("" + string(global.hm_module_vars[$ "mod:options"].intropan)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossoutros)) + "*") + string(global.hm_module_vars[$ "mod:options"].rads)) + "*") + string(global.hm_module_vars[$ "mod:options"].weaponnames)) + "*") + string(global.hm_module_vars[$ "mod:options"].coopchests)) + "*") + string(global.hm_module_vars[$ "mod:options"].portals)) + "*") + string(global.hm_module_vars[$ "mod:options"].rogue));
;
scrHMTrace(_hml__str);
;
return true;
;
}
}
if ((argument0 == "rogue")) {
{
if ((global.hm_module_vars[$ "mod:options"].rogue == "1")) {
{
scrHMTrace("rogue will find strike canisters, idpd will not drop strike ammo, less rads");
;
global.hm_module_vars[$ "mod:options"].rogue = "0";
;
}
} else {
if ((global.hm_module_vars[$ "mod:options"].rogue == "0")) {
{
scrHMTrace("rogue will find rad canisters, idpd spawned after portal can drop strike ammo");
;
global.hm_module_vars[$ "mod:options"].rogue = "1";
;
}
}
}
hm_options_mod_gml_basicsave();
;
var _hml__str = ((((((((((((("" + string(global.hm_module_vars[$ "mod:options"].intropan)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossoutros)) + "*") + string(global.hm_module_vars[$ "mod:options"].rads)) + "*") + string(global.hm_module_vars[$ "mod:options"].weaponnames)) + "*") + string(global.hm_module_vars[$ "mod:options"].coopchests)) + "*") + string(global.hm_module_vars[$ "mod:options"].portals)) + "*") + string(global.hm_module_vars[$ "mod:options"].rogue));
;
scrHMTrace(_hml__str);
;
return true;
;
}
}
if ((argument0 == "flames")) {
{
if ((global.hm_module_vars[$ "mod:options"].flames == "1")) {
{
scrHMTrace("original nt flames");
;
global.hm_module_vars[$ "mod:options"].flames = "0";
;
}
} else {
if ((global.hm_module_vars[$ "mod:options"].flames == "0")) {
{
scrHMTrace("recoded flames, can lag a bit with the dragon, there are a lot of projectiles");
;
global.hm_module_vars[$ "mod:options"].flames = "1";
;
}
}
}
hm_options_mod_gml_basicsave();
;
var _hml__str = ((((((((((((((("" + string(global.hm_module_vars[$ "mod:options"].intropan)) + "*") + string(global.hm_module_vars[$ "mod:options"].bossoutros)) + "*") + string(global.hm_module_vars[$ "mod:options"].rads)) + "*") + string(global.hm_module_vars[$ "mod:options"].weaponnames)) + "*") + string(global.hm_module_vars[$ "mod:options"].coopchests)) + "*") + string(global.hm_module_vars[$ "mod:options"].portals)) + "*") + string(global.hm_module_vars[$ "mod:options"].rogue)) + "*") + string(global.hm_module_vars[$ "mod:options"].flames));
;
scrHMTrace(_hml__str);
;
return true;
;
}
}
if ((argument0 == "options")) {
{
scrHMTrace(("/ratrevive - rat revival (0=off, 1=on): " + string(global.hm_module_vars[$ "mod:options"].ratrevive)));
;
scrHMTrace(("options:" + global.hm_module_vars[$ "mod:options"].intropan), global.hm_module_vars[$ "mod:options"].bossoutros, global.hm_module_vars[$ "mod:options"].rads, global.hm_module_vars[$ "mod:options"].weaponnames, global.hm_module_vars[$ "mod:options"].coopchests, global.hm_module_vars[$ "mod:options"].portals, global.hm_module_vars[$ "mod:options"].rogue, (global.hm_module_vars[$ "mod:options"].flames + "\n\t\t---this mod has a save file and will remember options---\n\t\t/intropan -freezes the game and pans to bosses\n\t\t/bossoutros -pauses and pans on boss death\n\t\t/rads -enemies absorb rads(drop when they are killed)\n\t\t/weaponnames -some weapons are renamed(chicken sword = sword)\n\t\t/coopchests -ammo for all players in co-op\n\t\t/portals -fancy portals, waits for all alive players in Co op\n\t\t/rogue -rogue will find rad canisters, idpd can drop strike ammo\n\t\t/flames -recoded flame projectiles, adds a afterburn and lets other damage sources hurt them"));
;
return true;
;
}
}
}

