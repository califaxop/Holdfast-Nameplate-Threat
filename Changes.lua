-- What's new (the Changelogs tab in the settings window, Suite.lua): the latest versions, newest
-- first, in players' words ("We've fixed...", "We've added..."). Updated with each release.
local _, ns = ...
ns.Suite.Changes("Holdfast", {
  { "6.5.3", {
    "We've made Holdfast ready for WoW: Forever 1.60.2 (on the test realm now): it lists both 1.60.1 and 1.60.2, so it won't show as out of date when 1.60.2 arrives. We checked what it uses against 1.60.2's code and nothing it needs changes.",
  } },
  { "6.5.2", {
    "We've fixed the addon's description at the top of the settings window running under the search box when several of our addons are installed: it now stops short of it, in a smaller font on two lines when it's long.",
  } },
  { "6.5.1", {
    "We've replaced \"the game's\" with Blizzard in the settings (Threat: Replace the Blizzard aggro highlight; Blizzard nameplates).",
  } },
  { "6.5.0", {
    "We've made the target arrow bounce and flash so your eye finds it at once (Display: Bounce and flash the arrow, on by default; off keeps it still). It's also a little bigger, in a softer gold.",
  } },
  { "6.4.0", {
    "We've added Center debuffs above the nameplate (Display, on by default): on Blizzard nameplates the enemy's debuffs now sit centred over the health bar instead of starting from its left.",
  } },
})
