snd_play(sndExplosion)
with(instance_create(x, y, Explosion)) if(scrHMEnabled()) {
    hm_hyper_art122=true;
    var _draw=scrHMBindDraw(scrHMHyperBlastDraw122,depth,id);
    if(instance_exists(_draw)) visible=false;
}