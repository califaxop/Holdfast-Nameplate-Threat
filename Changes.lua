-- What's new (the Changelogs tab in the settings window, Suite.lua): the latest versions, newest
-- first, in players' words ("We've fixed...", "We've added..."). Updated with each release.
local _, ns = ...
ns.Suite.Changes("Holdfast", {
  { "6.5.1", {
    "We've called Blizzard's own nameplates and aggro highlight Blizzard (Default) in the settings, rather than \"the game's\" (Threat: Replace the Blizzard (Default) aggro highlight).",
  } },
  { "6.5.0", {
    "We've made the target arrow bounce and flash so your eye finds it at once (Display: Bounce and flash the arrow, on by default; off keeps it still). It's also a little bigger, in a softer gold.",
  } },
  { "6.4.0", {
    "We've added Center debuffs above the nameplate (Display, on by default): on Blizzard (Default) nameplates the enemy's debuffs now sit centred over the health bar instead of starting from its left.",
  } },
})
