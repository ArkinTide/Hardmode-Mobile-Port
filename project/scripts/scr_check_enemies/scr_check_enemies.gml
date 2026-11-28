/// @function scr_check_enemies
/// @param amount=0
function scr_check_enemies(_amount = 0) {
    if(scrHMPendingBoss()) return true;
    var _count = instance_number(enemy) + instance_number(becomenemy) - instance_number(Van) - instance_number(BigDogMissile);
    if (scrHMEnabled() && _count > _amount) _count -= scrHMClearExemptCount118();
    return _count > _amount;
}