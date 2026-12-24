--!strict
-- Speed - the server-owned speed stat. The client only ever displays it.

local Speed = {}

--- One treadmill tick. Gain is per second; result never exceeds max.
function Speed.treadmillStep(
	speed: number,
	gainPerSecond: number,
	dt: number,
	mult: number,
	max: number
): number
	if dt <= 0 or gainPerSecond <= 0 then
		return math.min(speed, max)
	end
	return math.min(max, speed + gainPerSecond * mult * dt)
end

--- The Humanoid WalkSpeed to apply for a given stat.
function Speed.walkSpeed(
	speed: number,
	carrying: boolean,
	carryMult: number,
	minCarry: number
): number
	if not carrying then
		return speed
	end
	return math.max(minCarry, speed * carryMult)
end

function Speed.canEnter(speed: number, requiredSpeed: number): boolean
	return speed >= requiredSpeed
end

--- Highest zone index the speed unlocks (0 if none). Requirements are in zone
--- order; a gap (a locked zone between unlocked ones) stops the scan, because
--- zones are entered in sequence.
function Speed.highestZone(speed: number, requirements: { number }): number
	local best = 0
	for i, req in requirements do
		if speed >= req then
			best = i
		else
			break
		end
	end
	return best
end

return Speed
