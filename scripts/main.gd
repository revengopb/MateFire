extends Control

func _ready() -> void:
	_build_lobby()

func _build_lobby() -> void:
	for child in get_children():
		child.queue_free()
	var background := ColorRect.new()
	background.color = Color("#171717")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_bottom", 22)
	add_child(margin)
	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 12)
	margin.add_child(layout)
	var header := HBoxContainer.new()
	layout.add_child(header)
	var title := Label.new()
	title.text = "MATE FIRE"
	title.add_theme_font_size_override("font_size", 32)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)
	var profile := Label.new()
	profile.text = "LV. %d   %s" % [MateGame.profile.level, MateGame.profile.nickname]
	header.add_child(profile)
	var subtitle := Label.new()
	subtitle.text = "BATTLE ROYALE  •  SEASON 1"
	subtitle.add_theme_color_override("font_color", Color("#aaaaaa"))
	layout.add_child(subtitle)
	var menu := GridContainer.new()
	menu.columns = 3
	menu.size_flags_vertical = Control.SIZE_EXPAND_FILL
	menu.add_theme_constant_override("h_separation", 10)
	menu.add_theme_constant_override("v_separation", 10)
	layout.add_child(menu)
	_add(menu, "PLAY", "res://scenes/game_modes_screen.tscn")
	_add(menu, "CHARACTERS", "res://scenes/character_screen.tscn")
	_add(menu, "WEAPON VAULT", "res://scenes/weapon_screen.tscn")
	_add(menu, "STORE", "res://scenes/shop_screen.tscn")
	_add(menu, "PLAYER STATS", "res://scenes/stats_screen.tscn")
	_add(menu, "CUSTOM ROOM", "res://scenes/custom_room_screen.tscn")
	_add(menu, "CRAFTLAND", "res://scenes/craftland_screen.tscn")
	_add(menu, "MISSIONS", "res://scenes/missions_screen.tscn")
	_add(menu, "FRIENDS", "res://scenes/friends_screen.tscn")
	_add(menu, "INVENTORY", "res://scenes/inventory_screen.tscn")
	_add(menu, "BOOYAH PASS", "res://scenes/booyah_pass_screen.tscn")
	_add(menu, "GUILDS", "res://scenes/guild_screen.tscn")
	_add(menu, "SETTINGS", "res://scenes/settings_screen.tscn")
	var footer := Label.new()
	footer.text = "LTmateeeee presents • MATE FIRE"
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_color_override("font_color", Color("#888888"))
	layout.add_child(footer)

func _add(parent: GridContainer, label_text: String, scene_path: String) -> void:
	var button := Button.new()
	button.text = label_text
	button.custom_minimum_size = Vector2(0, 68)
	button.add_theme_font_size_override("font_size", 16)
	button.pressed.connect(func(): get_tree().change_scene_to_file(scene_path))
	parent.add_child(button)
