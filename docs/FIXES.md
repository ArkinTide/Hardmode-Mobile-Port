# Hardmode Mobile Port 1.2.3 (build 30)

- Android now spends less time waiting actively between frames. Projectile callbacks, actor drawing and common instance queries also do less work. The 30 Hz simulation and the selected display rate are unchanged.
- Bomb Launcher shots check the path to the next position, bounce off walls and recover from point-blank launches inside a wall. The fuse still runs for 60 logic ticks.
- Each sleeping assassin keeps one disguise until it wakes.
- Hardmode settings load before the run starts. Changes are checked on disk and a previous valid copy is kept. Android also queues local edits while shared storage is unavailable.


# Gameplay changes in 1.2.2

Build 27 adds Simplified Chinese names and tips for all 68 IGOTGUNZ weapons, 13 damage labels, the settings switch and the custom group. English labels and persistent weapon IDs stay unchanged.

In Hard mode, stage boss replacements begin at H2. Reflected shots can hit DA GUN GOD. Golden tanks use blue IDPD shots and an IDPD death explosion, and their attacks spare IDPD units.

On mobile, the Loop 1+ Captain uses the replacement encounter's attack schedule. The HQ entrance and exit remain in place. Extra bosses gain 5% of base HP per Loop. All three Big Bandit variants aim at the player for each shot. Activated guardian pillars keep their state off screen. The throne carpet stays visible. Walking off the platform after Throne II now follows the 1.1.9 exit check while the extended floor remains.

Mobile includes 68 IGOTGUNZ weapons. Test the saved gold weapon by switching the mod off, restarting, checking for the Golden Revolver, and switching it back on. Verify the original loadout separately for each character. Desktop uses the b24 platform exit check and keeps its NTT-specific chat and menu integrations.

The Loop 1+ Captain uses the b25 attack clock for HQ and replacement encounters. The three stage Big Bandit variants share equal odds at 1-3 from Loop 1. Snow art uses eight native strips and a centered death animation. Defeating Titank releases the stage 5-3 exit. HQ tanks use their police skin and original rocket movement. The eight IGOTGUNZ melee swings and both lightning callbacks use the mobile engine. The NTT debug chat and GRILLSKILLS desktop interface are not part of this mobile release.


The mobile population pass now distinguishes real stage Bandits from converted extra actors. Repeated draws use one body sprite through attack and recovery. The 0-0 and 7-5 routes, Crown Vault and HQ-5 exclude random extra bosses. The 7-5 police wave remains independent. This update also covers caster limits, minigunner spacing, HQ tank rolls, the mansion pool, Greater Guardian exclusivity, the two Hyper weapon effects and stage boss health bars over 1,000 HP. See [the area-by-area review](B25-REVIEW.zh-CN.md).
