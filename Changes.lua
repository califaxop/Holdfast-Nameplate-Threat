-- What's new (the Changelogs tab in the settings window, Suite.lua): the latest versions, newest
-- first, in players' words ("We've fixed...", "We've added..."). Updated with each release.
local _, ns = ...
ns.Suite.Changes("Holdfast", {
  { "6.3.1", {
    "We've fixed the target arrow following the enemy's debuffs sideways: it now stays centred over the nameplate, just above the debuffs.",
  } },
  { "6.3.0", {
    "We've added Mark my target (Display, on by default): a gold arrow above your target's nameplate, so it stands out when many enemies glow the same. The game's own nameplates only: FlareUI and EllesmereUI mark your target themselves.",
  } },
})
