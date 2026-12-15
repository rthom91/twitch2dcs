local lfs = require("lfs")

local INPUT_DIR = "Config/Input/Twitch2DCS/"
local CMD_ID = "40201"
local DEFAULT_COMBO = "Ctrl+Shift+."

local function extractKeyboard(data, cmd)
	local pos = data:find(cmd)
	if not pos then return nil end
	local after = data:sub(pos)
	local key = after:match('%["key"%]%s*=%s*"([^"]+)"')
	if not key or key:find("^JOY_") or key:find("^MOUSE_") then return nil end

	local mods = {}
	local ref = after:match('%["reformers"%]%s*=%s*{(.-)}')
	if ref then
		for m in ref:gmatch('"([^"]+)"') do
			local rl = m:lower()
			if rl:find("ctrl") then table.insert(mods, "Ctrl")
			elseif rl:find("shift") then table.insert(mods, "Shift")
			elseif rl:find("alt") then table.insert(mods, "Alt")
			end
		end
	end
	if #mods > 0 then
		return table.concat(mods, "+") .. "+" .. key
	end
	return key
end

local function scanFor(dir, cmd)
	local function scan(d)
		local ok, it, st = pcall(lfs.dir, d)
		if not ok then return end
		for e in it, st do
			if e ~= "." and e ~= ".." then
				local p = d .. e
				local a = lfs.attributes(p)
				if a and a.mode == "directory" then
					local r = scan(p .. "/")
					if r then return r end
				elseif e:match("%.lua$") then
					local fh = io.open(p, "r")
					if fh then
						local data = fh:read("*a")
						fh:close()
						local combo = extractKeyboard(data, cmd)
						if combo then return combo end
					end
				end
			end
		end
	end
	return scan(dir)
end

local function readBind()
	local combo = scanFor(lfs.writedir() .. INPUT_DIR, CMD_ID)
	return combo or DEFAULT_COMBO
end

return function(ui)
	if not ui or not ui.window then return end

	local currentCombo = nil
	local callback = function()
		if ui.nextMode then
			ui:nextMode()
		end
	end

	local function apply(combo)
		if combo == currentCombo then return end

		if currentCombo and ui.window.removeHotKeyCallback then
			ui.window:removeHotKeyCallback(currentCombo, callback)
		end

		if combo and combo ~= "" and combo ~= "NONE" then
			ui.window:addHotKeyCallback(combo, callback)
			currentCombo = combo
		else
			currentCombo = nil
		end
	end

	apply(readBind())

	ui.refreshHotkey = function()
		apply(readBind())
	end
end
