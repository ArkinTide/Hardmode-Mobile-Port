# Hardmode Mobile Port 1.2.3 (build 30)

- Android now spends less time waiting actively between frames. Projectile callbacks, actor drawing and common instance queries also do less work. The 30 Hz simulation and the selected display rate are unchanged.
- Bomb Launcher shots check the path to the next position, bounce off walls and recover from point-blank launches inside a wall. The fuse still runs for 60 logic ticks.
- Each sleeping assassin keeps one disguise until it wakes.
- Hardmode settings load before the run starts. Changes are checked on disk and a previous valid copy is kept. Android also queues local edits while shared storage is unavailable.

See [installation and checksums](docs/INSTALL.md), [release notes](docs/RELEASE-NOTES.md), [gameplay changes](docs/FIXES.md) and [build instructions](BUILDING.md).

The Windows gameplay runner passed 11 scenarios with 652 checks. Both mobile packages were inspected against build 29. Physical Android and iOS testing is pending.

IGOTGUNZ is enabled by default under Settings → Game. Switch it off to use a Golden Revolver in place of a saved IGOTGUNZ gold weapon. Switch it on again to restore the saved weapon for each character, including after restarting the game.
