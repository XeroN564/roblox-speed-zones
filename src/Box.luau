--!strict
-- Box - point-in-box in a box's OWN space. The caller converts the world point
-- with part.CFrame:PointToObjectSpace(p) and passes the scalars, which keeps
-- this rule free of Roblox datatypes.

local Box = {}

function Box.contains(
	lx: number,
	ly: number,
	lz: number,
	sx: number,
	sy: number,
	sz: number
): boolean
	return math.abs(lx) <= sx / 2 and math.abs(ly) <= sy / 2 and math.abs(lz) <= sz / 2
end

--- Same, with every half-size grown by `margin` studs.
function Box.containsGrown(
	lx: number,
	ly: number,
	lz: number,
	sx: number,
	sy: number,
	sz: number,
	margin: number
): boolean
	return Box.contains(lx, ly, lz, sx + margin * 2, sy + margin * 2, sz + margin * 2)
end

return Box
