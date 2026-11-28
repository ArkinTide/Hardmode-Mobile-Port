// Execute real joystick and collision resources in the private host Runner.
function scrHMGameplayControl1108() {
    if (mode != "controls118" || ticks != 20) return;
    scrHMGameplayCheck(scrHMTouchStrength1108(3.5,32)==0 && scrHMTouchStrength1108(0,32)==0,
        "radial dead zone suppresses touch jitter");
    scrHMGameplayCheck(abs(scrHMTouchStrength1108(17.92,32)-.5)<.0001
        && scrHMTouchStrength1108(80,32)==1, "touch response uses the whole analog range");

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
