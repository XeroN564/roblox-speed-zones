# roblox-speed-zones

Three small modules for "+1 speed" games: a server-owned speed stat with zone gates (`Speed`), zone bounds checks (`Box`) and guardians that chase players (`Chase`).

Taken from my Roblox game *Steal a Hero Girl*.

## Usage

```lua
speed = Speed.treadmillStep(speed, 2, dt, 1, 500) -- +2 per second, max 500
if Speed.canEnter(speed, zone.requiredSpeed) then
	-- open the gate
end

local p = zonePart.CFrame:PointToObjectSpace(root.Position)
local s = zonePart.Size
local inside = Box.contains(p.X, p.Y, p.Z, s.X, s.Y, s.Z)

local x, z = Chase.step(guard.X, guard.Z, root.Position.X, root.Position.Z, 20, dt)
```

## Test

Runs without Roblox Studio, using [Lune](https://github.com/lune-org/lune):

```bash
aftman install
lune run test
```
