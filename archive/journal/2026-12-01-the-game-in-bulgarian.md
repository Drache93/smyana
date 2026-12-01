# The game in Bulgarian (2026-12-01)

Dominic asked how easy it would be to have the whole game in Bulgarian with a button to switch, and then said to add
it as a pull request, not for the Game Off submission (his words: `archive/notes/2026-12-01-dominic-bulgarian.md`).

The game has little text, but it is spread out: the menus, the hints and tips at the foot of the screen, the order
signs and the packs, what the men say (`data/survival.json`), the letters between places (`data/route.json`), the
tally and the morning after. Rather than change every place that makes a line, every place that draws one turns it as
it draws it: `tr()` (`src/smyana/lang.lobster`) looks the English up in `data/lang/bg.json`. Lines built with numbers
or names in them ("17 of 20 men here", "Three hours on the road. They come in after dark.") are matched by a line with
`%` where the numbers go, and the parts are turned too. A man's state ("hungry, tired and asleep") is put together from
words, so it turns each word as it is made. The answers are kept, so a frame looks nothing up twice.

Old Standard, the face the game has used since 2026-11-24, was made for Cyrillic as well as Latin: the title has always
been Смяна in it. So the font needed nothing and Creel was not touched.

The switch is the middle word of the title menu (Start / Български / Quit) and of the Escape menu (Resume / Български /
Quit), each written in the language it switches to. It switches at once, mid-game. In the browser a Bulgarian browser,
or `?bg`, starts in Bulgarian.

Pictures: `archive/images/2026-12-01/03-...` on. The translation is Claude's: a Bulgarian speaker should read it over,
above all the letters (which are Claude's stand-ins for Dominic's anyway) and the men's lines.
