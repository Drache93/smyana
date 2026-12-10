# The installed Creel (2026-12-06)

Smyana kept Creel as a git submodule, pinned at a 13 November commit. Creel has since moved 337 commits on: it split
into core and addons (Casaide/creel#265), and games stopped keeping it as a submodule (Casaide/creel#290). A game now
installs Creel once (`npm install -g github:Casaide/creel`), names the addons it uses in `creel.json`, and imports
Creel's modules by name, with the `creel` command putting Creel's folders on Lobster's import path (#140).

What changed for Smyana:

- No `creel/` folder and no `.gitmodules`. `creel.json` names the addons (`strategy`, `fog`, `iso`), the program, and
  the check.
- `tools/creel.sh` finds the installed Creel, and gives Lobster's `--import` arguments for the runs that don't go
  through the `creel` command: the web build, the macOS download, the playtest harness, and lint (lobsterfmt has no
  `--import`, so lint reads each program through a small wrapper of `import from` lines).
- `smyana/sim.lobster` imports in the order of Creel's `examples/plain/src/sim_modules.lobster`, with the strategy
  addon's `lib.scenario`, `lib.recipes`, `lib.carry` and the Lua API, then `import strategy` and `import visibility`
  last, which install the addons.
- `hooks/active.lobster` defines the hook points Creel added since: `pack_check`, `hook_tick`, `hook_can_place`,
  `hook_can_make`. All pass, as before.
- Creel's core now has a global `road`, so locals named `road` in `threats`, `woods` and `smyana.lobster` are `way`.
- `unit_walk` moved into the iso addon's world drawing, which Smyana doesn't use: Smyana has its own copy in
  `smyana/men_view.lobster`.
- `tools/gen_reset.py` reads core, the strategy and fog addons' sim modules, and leaves the registries an addon fills
  as it's imported. Put back between places, the strategy addon's own unit columns would be lost.

The route plays through the same: every leg's time is unchanged, and `run_check` is all `ok`. Fights come out a little
differently (the patrol fight, the camp, one name in the tally), from changes in Creel's combat and movement since
13 November. The first seconds of the game look the same:

![The old Creel on the left, the installed one on the right](../images/2026-12-06/01-old-creel-and-installed-creel.png)
