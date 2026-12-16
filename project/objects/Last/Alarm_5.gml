if(scrHMChiefAlarm1115()) exit;
if (drawspr == sprLastWarpIn) {
    scrHMChiefSummon1115()
    snd_play_hit_big(sndLastTeleportShoot, 0)

    scrTarget()

    if (instance_exists(target)) {
        var _count=scrHMEnabled()?max(1,floor(GameCont.loops)):1;
        var _spacing=min(16,120/max(1,_count-1)),_aim=point_direction(x,y,target.x,target.y);
        for(var _ball=0;_ball<_count;_ball++) with(instance_create(x,y,LastBall)) {
            hitid=other.hitid;team=other.team;creator=other.id;
            motion_add(_aim+(_ball-(_count-1)*.5)*_spacing,6*timescale);
        }

        if target.x > x right = 1
        else right = -1
    }
}

drawspr = sprLastIdle
charge = 0

alarm[1] = scrHMChiefDecisionDelay1117()
