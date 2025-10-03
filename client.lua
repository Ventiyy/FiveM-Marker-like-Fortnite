local isenabled = true
local linecolor = { r = 120, g = 50, b = 255, a = 200 }
local lineheight = 500.0
local linethickness = 0.06
local idle = 500
local wp = nil
local bottomishard = nil

local function thewaytoyourfridge()
	if not IsWaypointActive() then
		return nil
	end
	local blip = GetFirstBlipInfoId(8)
	if not DoesBlipExist(blip) then
		return nil
	end
	local coords = GetBlipInfoIdCoord(blip)
	return vector3(coords.x, coords.y, coords.z)
end

local function fortnitemarkeruwu(x, y, z)
    local r = linecolor.r
    local g = linecolor.g
    local b = linecolor.b
    local a = linecolor.a
    local o = linethickness
    local top = z + lineheight
    DrawLine(x, y, z, x, y, top, r, g, b, a)
    DrawLine(x + o, y, z, x + o, y, top, r, g, b, a)
    DrawLine(x - o, y, z, x - o, y, top, r, g, b, a)
    DrawLine(x, y + o, z, x, y + o, top, r, g, b, a)
    DrawLine(x, y - o, z, x, y - o, top, r, g, b, a)
end

CreateThread(function()
	while true do
		Wait(0)
        if not isenabled then
            Wait(idle)
			goto continue
		end
        local current = thewaytoyourfridge()
        if current == nil then
            wp = nil
            bottomishard = nil
            Wait(idle)
			goto continue
		end
		local changed = false
        if wp == nil then
			changed = true
		else
            local dx = current.x - wp.x
            local dy = current.y - wp.y
            local dz = current.z - wp.z
			if (dx*dx + dy*dy + dz*dz) > 0.25 then
				changed = true
			end
		end
		if changed then
            local gz = current.z
            local found, z = GetGroundZFor_3dCoord(current.x, current.y, current.z, false)
			if found then
				gz = z + 0.05
			end
            bottomishard = gz
            wp = current
		end
        if bottomishard ~= nil then
            fortnitemarkeruwu(current.x, current.y, bottomishard)
        end
		::continue::
	end
end)
