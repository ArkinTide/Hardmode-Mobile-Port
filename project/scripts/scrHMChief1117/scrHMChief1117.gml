// b25 shortens only the recovery assigned when an attack ends.
function scrHMChiefDecisionDelay1117() {
    var _delay=10+(hp/max_hp)*15;
    if(scrHMEnabled() && instance_exists(GameCont) && GameCont.loops>0) _delay=max(1,round(_delay*.8));
    return _delay;
}
