# Hardmode Mobile Port 1.2.3 (build 31)

Sleeping assassins now lie still and blink. Build 30 could freeze a frog, a gator or broken pixels in place because the sprite itself contained the wrong images. This update restores all 14 frames and their source layers. Damage and nearby players still wake the assassin. The jungle variant keeps its own hiding animation.

[Download the APK, IPA and SHA-256 file on MEGA](https://mega.nz/folder/7TY3wZRB#PgQeCYQzxvrVGjfjX6YefA). Choose the files ending in `-build31`. Back up your saves before updating. Android keeps the existing app ID and certificate. Re-sign the IPA before installation.

## Other changes in 1.2.3

- Android now spends less time waiting actively between frames. Projectile callbacks, actor drawing and common instance queries also do less work. The 30 Hz simulation and the selected display rate are unchanged.
- Bomb Launcher shots check the path to the next position, bounce off walls and recover from point-blank launches inside a wall. The fuse still runs for 60 logic ticks.
- Hardmode settings load before the run starts. Changes are checked on disk and a previous valid copy is kept. Android also queues local edits while shared storage is unavailable.

See [installation and checksums](docs/INSTALL.md), [release notes](docs/RELEASE-NOTES.md), [gameplay changes](docs/FIXES.md) and [build instructions](BUILDING.md).

The Windows gameplay runner passed 13 scenarios with 1,101 checks. We compared all 14 frames in the APK, IPA and Windows game data with the reference artwork and checked the rendered animation at 30 and 60 FPS. Installation, startup and performance on physical phones remain untested.

IGOTGUNZ is enabled by default under Settings → Game. Switch it off to use a Golden Revolver in place of a saved IGOTGUNZ gold weapon. Switch it on again to restore the saved weapon for each character, including after restarting the game.
