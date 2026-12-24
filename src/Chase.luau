--!strict
-- Chase - guardian movement on the ground plane. Pure x/z scalars.

local Chase = {}

function Chase.distance(ax: number, az: number, bx: number, bz: number): number
	local dx, dz = bx - ax, bz - az
	return math.sqrt(dx * dx + dz * dz)
end

--- Move from (x, z) toward (tx, tz) by at most speed * dt; never overshoots.
function Chase.step(
	x: number,
	z: number,
	tx: number,
	tz: number,
	speed: number,
	dt: number
): (number, number)
	local d = Chase.distance(x, z, tx, tz)
	local stepLen = speed * dt
	if d <= stepLen or d == 0 then
		return tx, tz
	end
	local k = stepLen / d
	return x + (tx - x) * k, z + (tz - z) * k
end

return Chase
