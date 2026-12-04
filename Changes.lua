-- What's new (the Changelogs tab in the settings window, Suite.lua): the latest versions, newest
-- first, in players' words ("We've fixed...", "We've added..."). Updated with each release.
local _, ns = ...
ns.Suite.Changes("Holdfast", {
  { "6.3.0", {
    "We've added Mark my target (Display, on by default): a gold arrow above your target's nameplate, so it stands out when many enemies glow the same. The game's own nameplates only: FlareUI and EllesmereUI mark your target themselves.",
  } },
  { "6.2.2", {
    "We've fixed the game's own aggro highlight showing on enemy nameplates with \"Replace the game's aggro highlight\" on: it came back on a nameplate reused for a new enemy, until the setting was ticked again.",
  } },
})
