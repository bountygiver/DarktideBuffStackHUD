local mod = get_mod("BuffStackHUD")

local sort_by_alpha = false
--sort_by_alpha = true

local widgets = {
}
local lock_options = {}
lock_options[1] = { text = "Slot not Reserved", value = "" }

local migrated = mod:get("color_old_to_new")
if not migrated then
	mod:set("color_old_to_new", true)
end

for _, buff_name in pairs(mod.buff_names) do
	if not migrated then
		local old_color = mod:get("color_" .. buff_name)
		if old_color then
			mod:set("color_" .. buff_name, nil)
			if Color[old_color] then
				mod:set("color_new_" .. buff_name, Color[old_color](255, true))
			end
		end
	end
	widgets[#widgets + 1] = {
		setting_id = "group_" .. buff_name,
		type = "group",
		sub_widgets = {
			{
				setting_id = "enable_" .. buff_name,
				type = "checkbox",
				default_value = true
			},
			{
				setting_id = "showlabel_" .. buff_name,
				type = "checkbox",
				default_value = true
			},
			{
				setting_id = "color_new_" .. buff_name,
				type = "color",
				default_value = {255, 255, 255, 255},
			},
		}
	}
	lock_options[#lock_options + 1] = {
		text = "group_" .. buff_name,
		value = buff_name,
	}
end

for group_name, _ in pairs(mod.group_overrides) do
	if not migrated then
		local old_color = mod:get("color_g_" .. group_name)
		if old_color then
			mod:set("color_g_" .. group_name, nil)
			if Color[old_color] then
				mod:set("color_new_g_" .. group_name, Color[old_color](255, true))
			end
		end
	end
	widgets[#widgets + 1] = {
		setting_id = "group_g_" .. group_name,
		type = "group",
		sub_widgets = {
			{
				setting_id = "enable_g_" .. group_name,
				type = "checkbox",
				default_value = true
			},
			{
				setting_id = "showlabel_g_" .. group_name,
				type = "checkbox",
				default_value = true
			},
			{
				setting_id = "color_new_g_" .. group_name,
				type = "color",
				default_value = {255, 255, 255, 255},
			}
		}
	}
	lock_options[#lock_options + 1] = {
		text = "group_g_" .. group_name,
		value = "g_" .. group_name,
	}
end

if sort_by_alpha then
	table.sort(widgets, function(a, b)
		return mod:localize(a.setting_id) < mod:localize(b.setting_id)
	end)
	table.sort(lock_options, function(a, b)
		return mod:localize(a.text) < mod:localize(b.text)
	end)
end

local lock_settings = {}

for i = 1, mod.buff_max do
	lock_settings[#lock_settings + 1] = {
		setting_id = "lock_slot_" .. i,
		type = "dropdown",
		default_value = "",
		options = table.clone(lock_options)
	}
end

widgets[#widgets + 1] = {
	setting_id = "lock_slot_group",
	type = "group",
	sub_widgets = lock_settings,
}

widgets[#widgets + 1] = {
	setting_id = "hud_element_settings_group",
	type = "group",
	sub_widgets = {
		{
			setting_id = "stack_font_size",
			type = "numeric",
			default_value = 30,
			range = { 5, 50 },
			decimals_number = 0,
		},
		{
			setting_id = "label_font_size",
			type = "numeric",
			default_value = 15,
			range = { 5, 50 },
			decimals_number = 0,
		},
	},
}

return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = {
		widgets = widgets
	}
}
