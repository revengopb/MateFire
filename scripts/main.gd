extends Control

var content: VBoxContainer


func _ready() -> void:
	_build_lobby()


func _build_lobby() -> void:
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

	var layout := HBoxContainer.new()
	layout.add_theme_constant_override("separation", 25)
	margin.add_child(layout)

	var sidebar := VBoxContainer.new()
	sidebar.custom_minimum_size.x = 230
	sidebar.add_theme_constant_override("separation", 12)
	layout.add_child(sidebar)

	var logo := Label.new()
	logo.text = "MATE FIRE"
	logo.add_theme_font_size_override("font_size", 30)
	logo.add_theme_color_override("font_color", Color("#ffb52e"))
	sidebar.add_child(logo)

	_add_menu_button(sidebar, "LOBBY", _show_lobby)
	_add_menu_button(sidebar, "PROFILE", _show_profile)
	_add_menu_button(sidebar, "CHARACTERS", _show_characters)
	_add_menu_button(sidebar, "STATISTICS", _show_stats)
	_add_menu_button(sidebar, "WEAPON VAULT", _show_weapons)
	_add_menu_button(sidebar, "MISSIONS", _show_missions)
	_add_menu_button(sidebar, "INVENTORY", _show_inventory)
	_add_menu_button(sidebar, "STORE", _show_store)
	_add_menu_button(sidebar, "CRAFTLAND", _show_craftland)
	_add_menu_button(sidebar, "CUSTOM ROOM", _show_custom_room)
	_add_menu_button(sidebar, "SETTINGS", _show_settings)

	var main_panel := PanelContainer.new()
	main_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	main_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(main_panel)

	content = VBoxContainer.new()
	content.add_theme_constant_override("separation", 14)
	main_panel.add_child(content)

	_show_lobby()


func _add_menu_button(
	parent: VBoxContainer,
	label: String,
	action: Callable
) -> void:
	var button := Button.new()
	button.text = label
	button.custom_minimum_size.y = 42
	button.pressed.connect(action)
	parent.add_child(button)


func _clear_content() -> void:
	for child in content.get_children():
		child.queue_free()


func _add_heading(value: String) -> void:
	var heading := Label.new()
	heading.text = value
	heading.add_theme_font_size_override("font_size", 27)
	heading.add_theme_color_override("font_color", Color("#ffb52e"))
	content.add_child(heading)


func _add_button(value: String, action: Callable) -> void:
	var button := Button.new()
	button.text = value
	button.custom_minimum_size.y = 42
	button.pressed.connect(action)
	content.add_child(button)


func _add_text(value: String) -> void:
	var label := Label.new()
	label.text = value
	label.add_theme_font_size_override("font_size", 17)
	content.add_child(label)


func _show_lobby() -> void:
	_clear_content()
	_add_heading("MATE FIRE - BATTLE LOBBY")
	_add_text("Player: " + MateGame.profile.nickname)
	_add_text("Level: " + str(MateGame.profile.level))
	_add_text("Gold: " + str(MateGame.profile.gold))
	_add_text("Diamonds: " + str(MateGame.profile.diamonds))
	_add_text("Character: " + str(
		MateGame.characters.get_selected_character().get("name", "Kairo")
	))
	_add_text("Mode: " + MateGame.selected_mode)
	_add_text("Map: " + MateGame.selected_map)
	_add_text("Rank: " + MateGame.get_current_rank())

	_add_button("SELECT GAME MODE", _show_modes)
	_add_button("SELECT MAP", _show_maps)
	_add_button("PLAY", _play)


func _show_modes() -> void:
	_clear_content()
	_add_heading("GAME MODES")

	for mode in MateFireGameModes.get_all_modes():
		_add_button(mode, func(): _select_mode(mode))

	_add_button("BACK", _show_lobby)


func _select_mode(mode: String) -> void:
	MateGame.select_mode(mode)
	_show_lobby()


func _show_maps() -> void:
	_clear_content()
	_add_heading("SELECT MAP")

	for map_name in MateFireGameModes.get_all_maps():
		_add_button(map_name, func(): _select_map(map_name))

	_add_button("BACK", _show_lobby)


func _select_map(map_name: String) -> void:
	MateGame.select_map(map_name)
	_show_lobby()


func _show_profile() -> void:
	_clear_content()
	_add_heading("PLAYER PROFILE")
	_add_text("Nickname: " + MateGame.profile.nickname)
	_add_text("UID: " + MateGame.profile.player_uid)
	_add_text("Level: " + str(MateGame.profile.level))
	_add_text("XP: " + str(MateGame.profile.xp))
	_add_text("Gold: " + str(MateGame.profile.gold))
	_add_text("Diamonds: " + str(MateGame.profile.diamonds))
	_add_text("BR Rank: " + MateFireRankSystem.get_rank(
		MateGame.profile.br_rank_points
	))
	_add_text("CS Rank: " + MateFireRankSystem.get_rank(
		MateGame.profile.cs_rank_points
	))

	_add_heading("BADGES")
	for badge in MateGame.profile.get_active_badges():
		_add_text(badge)

	_add_button("BACK", _show_lobby)


func _show_characters() -> void:
	get_tree().change_scene_to_file("res://scenes/character_screen.tscn")


func _show_stats() -> void:
	get_tree().change_scene_to_file("res://scenes/stats_screen.tscn")


func _show_weapons() -> void:
	get_tree().change_scene_to_file("res://scenes/weapon_screen.tscn")


func _show_missions() -> void:
	_clear_content()
	_add_heading("MISSIONS")

	for mission in MateGame.missions.get_missions():
		_add_text(str(mission))

	_add_button("BACK", _show_lobby)


func _show_inventory() -> void:
	_clear_content()
	_add_heading("INVENTORY")

	for item in MateGame.inventory.get_inventory():
		_add_text(str(item))

	_add_button("BACK", _show_lobby)


func _show_store() -> void:
	_clear_content()
	_add_heading("MATE FIRE STORE")

	for item in MateFireStoreSystem.get_all_items():
		var item_data: Dictionary = item
		var item_name := str(item_data.get("name", "Item"))
		var price := int(item_data.get("price", 0))
		_add_button(
			item_name + " - " + str(price) + " Gold",
			func(): _buy_store_item(item_data)
		)

	_add_button("BACK", _show_lobby)


func _buy_store_item(item: Dictionary) -> void:
	var result: Dictionary = MateGame.inventory.purchase_item(
		item,
		MateGame.profile
	)

	_clear_content()
	_add_heading("STORE")
	_add_text(str(result.get("message", "Purchase unavailable.")))
	_add_button("CONTINUE SHOPPING", _show_store)
	_add_button("BACK", _show_lobby)


func _show_craftland() -> void:
	_clear_content()
	_add_heading("CRAFTLAND")
	_add_text("Create and manage your own maps.")
	_add_text("Local prototype: online publishing is not connected.")
	_add_button("CREATE MAP", _create_craftland_map)
	_add_button("BACK", _show_lobby)


func _create_craftland_map() -> void:
	MateGame.craftland.create_map("New Mate Fire Map", "Bermuda")
	_show_craftland()


func _show_custom_room() -> void:
	_clear_content()
	_add_heading("CUSTOM ROOM")
	_add_text("Create a local demo room.")
	_add_button("CREATE ROOM", _create_room)
	_add_button("BACK", _show_lobby)


func _create_room() -> void:
	MateGame.create_custom_room("Mate Fire Room")
	var room_info: Dictionary = MateGame.custom_room.get_room_info()

	_clear_content()
	_add_heading("ROOM CREATED")
	_add_text("Room Code: " + str(room_info.get("code", "")))
	_add_text("Map: " + str(room_info.get("map", "")))
	_add_text("Mode: " + str(room_info.get("team_mode", "")))
	_add_text("Local demo only - no online players.")
	_add_button("BACK", _show_lobby)


func _show_settings() -> void:
	_clear_content()
	_add_heading("SETTINGS")
	_add_text("Music: " + str(MateGame.settings.music_enabled))
	_add_text("Sound: " + str(MateGame.settings.sound_enabled))
	_add_text("Graphics: " + str(MateGame.settings.graphics_quality))
	_add_button("TOGGLE MUSIC", _toggle_music)
	_add_button("TOGGLE SOUND", _toggle_sound)
	_add_button("BACK", _show_lobby)


func _toggle_music() -> void:
	MateGame.settings.music_enabled = not MateGame.settings.music_enabled
	MateGame.save_game()
	_show_settings()


func _toggle_sound() -> void:
	MateGame.settings.sound_enabled = not MateGame.settings.sound_enabled
	MateGame.save_game()
	_show_settings()


func _play() -> void:
	_clear_content()
	_add_heading("MATCH PREVIEW")
	_add_text("Mode: " + MateGame.selected_mode)
	_add_text("Map: " + MateGame.selected_map)
	_add_text("Gameplay and matchmaking are not connected yet.")
	_add_button("BACK TO LOBBY", _show_lobby)
