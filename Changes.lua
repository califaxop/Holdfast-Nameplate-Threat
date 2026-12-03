-- What's new (the Changelogs tab in the settings window, Suite.lua): the latest versions, newest
-- first, in players' words ("We've fixed...", "We've added..."). Updated with each release.
local _, ns = ...
ns.Suite.Changes("Holdfast", {
  { "6.2.2", {
    "We've fixed the game's own aggro highlight showing on enemy nameplates with \"Replace the game's aggro highlight\" on: it came back on a nameplate reused for a new enemy, until the setting was ticked again.",
  } },
  { "6.2.1", {
    "We've added a Changelogs tab to the settings window (the note icon at the end of the icon row): the latest changes to each of our addons you have installed.",
  } },
})
