
g_island_names = {
  "Omerta",
  "Drassen",
  "San Mona",
  "Chitzena",
  "Grumm",
  "Estoni",
  "Cambria",
  "Tixa",
  "Alma",
  "Balime",
  "Meduna", 
  "Orta",
  "Arulco"
}

-- we will generate a pseudo random set of island names on-load
g_island_name_selection = {}

function _generate_island_names()
    local selected = {}
    local second_island = update_get_tile_by_index(1)
    local seed = math.floor(second_island:get_position_xz():x()) % #g_island_names
    local collect = {}
    local collected = 0
    while collected < 64 do

        if seed > 0 and collect[seed] == nil then
            local value = string.upper(g_island_names[seed])

            -- not used, add the number
            collected = collected + 1
            collect[seed] = value
            seed = (3 + seed) % #g_island_names
        else
            seed = (1 + seed) % #g_island_names
        end
    end
    for k, v in pairs(collect) do
        print(v)
        table.insert(selected, v)
    end

    print("generation done")
    return selected
end

function island_name_get(island_id)

    if #g_island_name_selection == 0 then
        local st, ret = pcall(function()
            return _generate_island_names()
        end)
        if not st then
            print(ret)
        else
            g_island_name_selection = ret
        end
        if #g_island_name_selection > 0 then
            return string.upper(g_island_name_selection[island_id])
        end
    end

    return string.upper(g_island_names[island_id])
end


g_override_get_tile_name = function(tile_id)
    return island_name_get(tile_id)
end

if g_rev_major == nil or g_rev_minor < 4 then
	-- revolution is not installed, tell the user
	update_screen_overrides = function(screen_w, screen_h, ticks)
		update_ui_text(20, 20, "Rev:Island Names needs Revolution mod 1.4+",
				110, 0, color_white, 0)
		return false
	end
end

if g_rev_mods ~= nil then
	table.insert(g_rev_mods, "Island Names 1")
end
