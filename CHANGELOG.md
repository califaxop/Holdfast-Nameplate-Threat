# Changelog

## 6.5.3

- We've made Holdfast ready for WoW: Forever 1.60.2 (on the test realm now): it lists both 1.60.1 and 1.60.2, so it won't show as out of date when 1.60.2 arrives. We checked what it uses against 1.60.2's code and nothing it needs changes.

## 6.5.2

- We've fixed the addon's description at the top of the settings window running under the search box when several of our addons are installed: it now stops short of it, in a smaller font on two lines when it's long.

## 6.5.1

- We've replaced "the game's" with Blizzard in the settings (Threat: Replace the Blizzard aggro highlight; Blizzard nameplates).

## 6.5.0

- We've made the target arrow bounce and flash so your eye finds it at once (Display: Bounce and flash the arrow, on by default; off keeps it still). It's also a little bigger, in a softer gold.

## 6.4.0

- We've added Center debuffs above the nameplate (Display, on by default): on Blizzard nameplates the enemy's debuffs now sit centred over the health bar instead of starting from its left. They follow Blizzard's own height above the name (Debuff Padding included); turned off, the
  game's own placement comes back. FlareUI and EllesmereUI place their own.

## 6.3.1

- We've fixed the target arrow following the enemy's debuffs sideways: it now stays centred over the nameplate, just above the debuffs.

## 6.3.0

- We've added Mark my target (Display, on by default): a gold arrow above your target's nameplate, so it stands out when many enemies glow the same. Blizzard nameplates only: FlareUI and EllesmereUI mark your target themselves. It sits above the enemy's debuffs (or its name) and follows them as they come and go.

## 6.2.2

- We've fixed Blizzard's own aggro highlight showing on enemy nameplates with "Replace the Blizzard aggro highlight" on: it came back on a nameplate reused for a new enemy, until the setting was ticked again.

## 6.2.1

- We've added a Changelogs tab to the settings window (the note icon at the end of the icon row): the latest changes to each of our addons you have installed.

## 6.2.0

- A new settings window in Blizzard's own Settings design, the same with any UI installed: the pages down the left (Threat, Glows, Display, Alerts, Overview, Status), gold setting names with Blizzard's checkboxes, sliders (with arrows) and buttons, white section headings, a search box that jumps to any setting. Hover a setting for what it does.
- The Bugs & Feedback window matches it.
- The glows and the threat overview still follow FlareUI and EllesmereUI.
- Tidied: the settings' old FlareUI / EllesmereUI styling is gone.
- With several of the author's addons installed, each settings window shows them all as icon tabs at its top left: click one for its settings, in the same place.

## 6.1.0

- "Bugs & Feedback" now sits at the top right of the settings window, next to the ×. It opens a window (like Questie's trace export) with the form's link to copy at the top, for bug reports, feedback and feature requests, and for a bug, one line to paste into the form with your version, the game client, what Holdfast follows, its settings and the glows showing; never your name, realm or guild. Also `/hf report`. The settings window is now solid and comes to the front when opened or clicked: with several addons' settings open, they no longer show through each other.

## 6.0.0 (Milestone 6: diagnostics, validation, release)

Everything from the test versions 5.1.0-5.4.0 below (milestones 2-5, never released on their
own), plus:

- `/hf status`: version, whose aggro and role (and what they resolve to now), glow style, %,
  Warn at, alerts, overview, the nameplate adapters in use and which UI addons were found,
  solo / party / raid, combat, and what the client lets addons do.
- `/hf threat [unit]`: one enemy (your target by default): its state and confidence, who it's
  on, every threat call's answer, and everyone's status on it.
- `/hf profile [seconds]`: count Holdfast's work for that long (default 10 s) and report.
- `/hf reset`: every setting back to its default, after `/hf reset yes`.
- Fixed: the alerts' Test button showed "Lost aggro: Unknown"; the overview shows "other*" (not
  "?*") for an enemy on someone outside your group, such as a totem; two overlapping labels in
  the settings window.
- The settings window is two columns (whose aggro, glows, preview and the overview on the left;
  display, the %, and alerts on the right): about 930 x 720 instead of a long 470-wide list.
- Alerts: your own message for each (lost it, on you, losing it, close to pulling), empty for the
  default; for each, whether the enemy's name goes after it ("Add Target Name", the name in
  white so it stands out from the red or orange), and a Test button (with your
  target's name, or a sample one). The name always goes after your message (after a space when
  your text ends in ":" or "-"): in groups the game can hide it, and Holdfast only hands it to
  the game to draw.
- Tests for a group without roles, a healer, several enemies at once and a recycled nameplate
  (32 offline tests).

## 5.4.0 (Milestone 5: notifications, overview, customization)

- Transition events (Events.lua): STATE_CHANGED, AGGRO_GAINED, AGGRO_LOST, PET_AGGRO_GAINED,
  PET_AGGRO_LOST, THREAT_UNSTABLE, THREAT_SECURE, TARGET_CHANGED, UNIT_UNTRACKABLE. Payloads
  carry the state, who it's on (observed or inferred), the role and confidence, and the % only
  when readable. A change of owner alone now counts as a change.
- `HoldfastAPI` for other addons: `RegisterCallback(event, fn)`, `UnregisterCallback(handle)`,
  `GetState(unit)`, `Events`.
- Alerts (off by default): sound (Blizzard's raid warning) and / or a message on screen, on red,
  and optionally on orange; not when an enemy first joins the fight; at most one every 2 s.
  A Test button in the settings.
- Threat overview (off by default; `/hf overview [all | unstable | lost | me | others]`): the
  enemies on your plates, most dangerous first, with state, who it's on, the % (a hidden one drawn
  by the game) and an asterisk when who it's on is inferred. Movable; remembers where it was.
  Built only when first shown; its half-second refresh runs only while it's shown.

## 5.3.0 (Milestone 4: rendering and performance)

- Event-driven: the 0.25 s ticker over every plate is gone. Threat-list updates are merged per
  enemy per frame; changes for everyone (situation, combat, target, roster, roles, pets) are
  merged into one pass per frame. A 1 s safety check runs only while you're in combat.
- Each nameplate is restyled only after a setting change (or a new enemy on it), and redrawn
  only when its state, shown %, target outline or style changes. A hidden % is passed to the
  game again each update, without comparing it.
- Animation manager: pixel-line and autocast glows share one `OnUpdate`, joined while shown;
  with none showing it stops.
- Nameplate adapters (Adapters.lua): EllesmereUI, FlareUI, Blizzard's plate, and a generic
  fallback; each validated before use, with the next one tried if it fails.
- `/hf perf`: plates tracked, indicators by adapter, threat evaluations, redraws vs unchanged,
  restyles, average update time, glows animating, safety check.
- `/hf icon` and `/hf aggro` restyle the plates at once.
- Offline: `tests/bench.py` (5.2.0 vs 5.3.0 on the mock: 3800 vs 140 redraws in 10 s with 20
  plates).

## 5.2.0 (Milestone 3: who it's attacking, and pet tracking)

- Ownership: each enemy's state says who it's attacking - you, your pet, a group tank, another
  member, a member's pet - from whoever has threat status 2-3 (observed), or "unknown" when
  nobody in your group does (inferred: someone outside it, a guardian, or hidden).
- "Whose aggro" modes: Me, My pet, **Me and my pet**, **The group's tanks** (every group-finder
  tank; with no tank roles set, you), and Auto.
- The group (members, their pets, their tank roles) is looked up once when it changes
  (roster, roles, pets, loading screens), not on every update; you're no longer asked about twice
  in a raid.
- Your pet: summoned, dismissed, died or replaced, the glows follow at once (`UNIT_PET`).
- `/hf debug` and `/hf scan` say who each enemy is on.
- Guardians and summons other than your pet can't be asked about by addons (no unit token):
  an enemy on one shows as "unknown".

## 5.1.0 (Milestone 2: classification and percentage)

- Three states: secure (green), unstable (orange), lost (red with "!"), plus hidden, none and
  unknown internally. Tank: orange when Blizzard's lead state says someone is closing in (1-2)
  or someone already has more threat (status 2). Not the tank: orange when you're above the tank
  but not yet pulling it (status 1). Both from the threat *state*, which Forever keeps readable
  in groups (`/hf debug` in a party: `secret: state=false values=true`).
- Where threat % is readable (solo), orange also starts at "Warn at" (default 80% of pulling it):
  your own % (not the tank), or the closest other's (the tank).
- Threat % beside the nameplate (off by default), with its distance and box opacity. A hidden %
  is handed to the game to draw (`SetFormattedText`), never read.
- Each state now carries ownership (on the followed unit / someone else, inferred), Blizzard's
  status and lead, the % and a confidence ("values", "state", "hidden", "none").
- Settings: the "Losing it / Close" glow row (show, flash, strength, interval, colour, per role),
  a third preview button, the % options and "Warn at".
- `/hf scan` and `/hf debug` show each state's confidence.

## 5.0.2 (Milestone 1: audit and fixes)

- Fixed: "Whose aggro: My pet" with no pet out showed your own aggro instead of nothing.
- Fixed: Holdfast no longer builds a new set of glow frames each time a nameplate switches
  between Blizzard's and EllesmereUI's / FlareUI's drawing, or the glow style changes; it reuses
  the ones it made. Before, these piled up over a play session.
- Fixed: hooks on Blizzard's nameplates are set once per nameplate (they were added again with
  each new set of frames, and the old ones kept running).
- Lighter: removed five unused glow sets per nameplate left over from an older design.
- Fixed: a threat update the game sends for your target (rather than its nameplate) now
  updates the glows at once instead of up to a quarter second later.
- Fixed: turning off "Replace the Blizzard aggro highlight" brings Blizzard's flare back at once.
- Fixed: with EllesmereUI installed and its window style off, the settings window's text was
  unreadable (EllesmereUI's quest tracker shrinks Blizzard's tracker fonts, which the window
  borrowed). The window no longer uses a font another addon has shrunk.
- No window-style settings any more: the settings window takes EllesmereUI's look when it's
  installed, else FlareUI's, else Blizzard's, on its own.
- Group role changes update the glows at once.
- Safer: a hidden group role is treated as no role.
- Settings saved by a newer version are kept if you go back a version.
- `/hf debug` also shows Blizzard's threat status, lead and % calls per enemy, and whether the
  game says it's hiding them, at every state change while it's on. New `/hf scan`: the same for
  every enemy at once.
- New: DEVELOPMENT.md, API_COMPATIBILITY.md, CHANGELOG.md and offline tests (`tests/`).

## 5.0.1

- The aggro diagnostic's helper frame is named `HoldfastProbeFrame` (was a generic leftover
  name from AggroGlow).

## 5.0.0

- Two states from Blizzard's "is it attacking you" answer, which addons can use even when the
  game hides threat. Tank: green while it's on you, red with a "!" when it isn't. Not the tank:
  green while it's on someone else, red with a "!" once it's on you.
- Blizzard's "Progressive" aggro flare is hidden on the nameplates Holdfast draws (setting).
- Removed the threat %, the "close" glow, "Warn at" and tooltip reading (the game hides them
  too often in groups).

Earlier versions: see "Recent changes" in README.md.
