extends Control

var character_list: VBoxContainer
var details: VBoxContainer


func _ready() -> void:
	_build_screen()


func _build_screen() -> void:
	var background := ColorRect.new()
	background.color = Color("#171717")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 30)
	margin.add_theme_constant_override("margin_right", 30)
	margin.add_theme_constant_override("margin_top", 25)
	margin.add_theme_constant_override("margin_bottom", 25)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 15)
	margin.add_child(layout)

	var header := HBoxContainer.new()
	layout.add_child(header)

	var title := Label.new()
	title.text = "CHARACTER VAULT"
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)

	var back := Button.new()
	back.text = "BACK"
	back.pressed.connect(_go_back)
	header.add_child(back)

	var columns := HBoxContainer.new()
	columns.add_theme_constant_override("separation", 20)
	columns.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(columns)

	character_list = VBoxContainer.new()
	character_list.custom_minimum_size.x = 260
	character_list.add_theme_constant_override("separation", 8)
	columns.add_child(character_list)

	var panel := PanelContainer.new()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	columns.add_child(panel)

	details = VBoxContainer.new()
	details.add_theme_constant_override("separation", 12)
	panel.add_child(details)

	_build_character_list()


func _build_character_list() -> void:
	for child in character_list.get_children():
		child.queue_free()

	for character in MateGame.characters.get_all_characters():
		var item: Dictionary = character

		var button := Button.new()
		button.text = str(item["name"])
		if item["id"] == MateGame.characters.selected_character:
			button.text += "  ✓"

		button.custom_minimum_size.y = 48
		button.pressed.connect(
			func(): _show_character(item)
		)
		character_list.add_child(button)


func _show_character(character: Dictionary) -> void:
	for child in details.get_children():
		child.queue_free()

	var heading := Label.new()
	heading.text = str(character["name"])
	heading.add_theme_font_size_override("font_size", 28)
	heading.add_theme_color_override("font_color", Color("#ffb52e"))
	details.add_child(heading)

	_add_detail("Role", str(character["role"]))
	_add_detail("Description", str(character["description"]))
	_add_detail("Status", "Unlocked" if character["unlocked"] else "Locked")
	_add_detail("Price", str(character["price"]) + " Gold")

	var character_id := str(character["id"])

	if character["unlocked"]:
		var select_button := Button.new()
		select_button.text = "SELECT CHARACTER"
		select_button.pressed.connect(
			func(): _select_character(character_id)
		)
		details.add_child(select_button)
	else:
		var unlock_button := Button.new()
		unlock_button.text = "UNLOCK CHARACTER"
		unlock_button.pressed.connect(
			func(): _unlock_character(character_id)
		)
		details.add_child(unlock_button)


func _add_detail(label_text: String, value: String) -> void:
	var row := HBoxContainer.new()
	details.add_child(row)

	var label := Label.new()
	label.text = label_text
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(label)

	var result := Label.new()
	result.text = value
	result.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	row.add_child(result)


func _select_character(character_id: String) -> void:
	MateGame.characters.select_character(character_id)
	MateGame.save_game()
	_build_character_list()
	_show_character(MateGame.characters.get_selected_character())


func _unlock_character(character_id: String) -> void:
	var result: Dictionary = MateGame.characters.unlock_character(
		character_id,
		MateGame.profile.gold
	)

	if result["success"]:
		MateGame.profile.gold -= int(result["gold_spent"])
		MateGame.save_game()

	_build_character_list()
	_show_character(MateGame.characters.get_character(character_id))


func _go_back() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
