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
	margin.add_theme_constant_override("margin_left", 35)
	margin.add_theme_constant_override("margin_right", 35)
	margin.add_theme_constant_override("margin_top", 25)
	margin.add_theme_constant_override("margin_bottom", 25)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 15)
	margin.add_child(layout)

	var header := HBoxContainer.new()
	layout.add_child(header)

	var title := Label.new()
	title.text = "MATE FIRE"
	title.add_theme_font_size_override("font_size", 34)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)

	var profile := Label.new()
	profile.text = "LV. %d   %s" % [
		MateGame.profile.level,
		MateGame.profile.nickname
	]
	header.add_child(profile)

	var subtitle := Label.new()
	subtitle.text = "BATTLE ROYALE  •  SEASON 1"
	subtitle.add_theme_color_override("font_color", Color("#aaaaaa"))
	layout.add_child(subtitle)

	var menu := GridContainer.new()
	menu.columns = 3
	menu.size_flags_vertical = Control.SIZE_EXPAND_FILL
	menu.add_theme_constant_override("h_separation", 14)
	menu.add_theme_constant_override("v_separation", 14)
	layout.add_child(menu)

	_add_menu_button(menu, "PLAY", _open_modes)
	_add_menu_button(menu, "CHARACTERS", _open_characters)
	_add_menu_button(menu, "WEAPON VAULT", _open_weapons)
	_add_menu_button(menu, "STORE", _open_store)
	_add_menu_button(menu, "PLAYER STATS", _open_stats)
	_add_menu_button(menu, "CUSTOM ROOM", _open_custom_room)
	_add_menu_button(menu, "CRAFTLAND", _open_craftland)
	_add_menu_button(menu, "MISSIONS", _open_missions)
	_add_menu_button(menu, "FRIENDS", _open_friends)
	_add_menu_button(menu, "INVENTORY", _open_inventory)
	_add_menu_button(menu, "BOOYAH PASS", _open_pass)
	_add_menu_button(menu, "SETTINGS", _open_settings)

	var footer := Label.new()
	footer.text = "LTmateeeee presents • MATE FIRE"
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_color_override("font_color", Color("#888888"))
	layout.add_child(footer)


func _add_menu_button(parent: GridContainer, label_text: String, action: Callable) -> void:
	var button := Button.new()
	button.text = label_text
	button.custom_minimum_size = Vector2(0, 75)
	button.add_theme_font_size_override("font_size", 17)
	button.pressed.connect(action)
	parent.add_child(button)


func _open_modes() -> void:
	get_tree().change_scene_to_file("res://scenes/game_modes_screen.tscn")


func _open_characters() -> void:
	get_tree().change_scene_to_file("res://scenes/character_screen.tscn")


func _open_weapons() -> void:
	get_tree().change_scene_to_file("res://scenes/weapon_screen.tscn")


func _open_store() -> void:
	get_tree().change_scene_to_file("res://scenes/shop_screen.tscn")


func _open_stats() -> void:
	get_tree().change_scene_to_file("res://scenes/stats_screen.tscn")


func _open_custom_room() -> void:
	get_tree().change_scene_to_file("res://scenes/custom_room_screen.tscn")


func _open_craftland() -> void:
	get_tree().change_scene_to_file("res://scenes/craftland_screen.tscn")


func _open_missions() -> void:
	_show_message("Missions system")


func _open_friends() -> void:
	_show_message("Friends: local prototype")


func _open_inventory() -> void:
	_show_message("Inventory system")


func _open_pass() -> void:
	_show_message("Booyah Pass system")


func _open_settings() -> void:
	_show_message("Settings system")


func _show_message(message_text: String) -> void:
	var dialog := AcceptDialog.new()
	dialog.dialog_text = message_text
	add_child(dialog)
	dialog.popup_centered()
