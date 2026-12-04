-- What's new (the Changelogs tab in the settings window, Suite.lua): the latest versions, newest
-- first, in players' words ("We've fixed...", "We've added..."). Updated with each release.
local _, ns = ...
ns.Suite.Changes("Holdfast", {
  { "6.4.0", {
    "We've added Center debuffs above the nameplate (Display, on by default): on the game's own nameplates the enemy's debuffs now sit centred over the health bar instead of starting from its left.",
  } },
  { "6.3.1", {
    "We've fixed the target arrow following the enemy's debuffs sideways: it now stays centred over the nameplate, just above the debuffs.",
  } },
})
