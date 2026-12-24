--!strict
local Speed = require("../src/Speed")
local Box = require("../src/Box")
local Chase = require("../src/Chase")

return {
	["carrying slows you but not below the floor"] = function()
		assert(Speed.walkSpeed(100, true, 0.85, 14) == 85)
		assert(Speed.walkSpeed(16, true, 0.85, 14) == 14)
		assert(Speed.walkSpeed(16, false, 0.85, 14) == 16)
	end,

	["exactly the required speed opens the gate"] = function()
		assert(Speed.canEnter(26, 26))
		assert(not Speed.canEnter(25.99, 26))
	end,

	["highest zone stops at the first locked one"] = function()
		assert(Speed.highestZone(30, { 16, 26, 40 }) == 2)
		assert(Speed.highestZone(10, { 16, 26 }) == 0)
	end,

	["a point on the box face is inside"] = function()
		assert(Box.contains(5, 0, 0, 10, 10, 10))
		assert(not Box.contains(5.01, 0, 0, 10, 10, 10))
		assert(Box.containsGrown(7, 0, 0, 10, 10, 10, 2))
	end,

	["chase never overshoots its target"] = function()
		local x, z = Chase.step(0, 0, 3, 4, 100, 1)
		assert(x == 3 and z == 4)
		x, z = Chase.step(0, 0, 3, 4, 1, 1)
		assert(math.abs(Chase.distance(0, 0, x, z) - 1) < 1e-9)
	end,
}
