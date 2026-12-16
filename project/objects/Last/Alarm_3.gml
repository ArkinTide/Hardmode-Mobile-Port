if(scrHMChiefAlarm1115()) exit;
scrTarget()
if (instance_exists(target)) {
    var _tries121=64;
    do {
        tarx = ((target.x + random(320)) - 160)
        tary = ((target.y + random(320)) - 160)
    } until (--_tries121<=0 || (point_distance(tarx, tary, target.x, target.y) > 80) && ((point_distance(tarx, tary, x, y) > 60) && (place_meeting(tarx, tary, Floor) && place_free(tarx, tary))));

    snd_play_hit_big(sndLastTeleport, 0)
    if (_tries121>0) x = ((instance_nearest(tarx, tary, Floor)).x + 16)
    if (_tries121>0) y = ((instance_nearest(tarx, tary, Floor)).y + 16)
    instance_create(x, y, PortalClear)
    drawspr = sprLastWarpIn
    drawimg = 0
    alarm[5] = 20
} else {
    instance_create(x, y, PortalClear)
    drawspr = sprLastWarpIn
    snd_play_hit_big(sndLastTeleport, 0)
    drawimg = 0
    alarm[5] = 20
}
