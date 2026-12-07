extends Control

var weapon_list: VBoxContainer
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
	title.text = "WEAPON VAULT"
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

	weapon_list = VBoxContainer.new()
	weapon_list.custom_minimum_size.x = 260
	weapon_list.add_theme_constant_override("separation", 8)
	columns.add_child(weapon_list)

	var detail_panel := PanelContainer.new()
	detail_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	columns.add_child(detail_panel)

	details = VBoxContainer.new()
	details.add_theme_constant_override("separation", 12)
	detail_panel.add_child(details)

	_build_weapon_list()


func _build_weapon_list() -> void:
	for child in weapon_list.get_children():
		child.queue_free()

	for weapon in MateFireWeaponSystem.get_all_weapons():
		var weapon_data: Dictionary = weapon

		var button := Button.new()
		button.text = weapon_data["name"]
		button.custom_minimum_size.y = 48
		button.pressed.connect(
			func(): _show_weapon(weapon_data)
		)
		weapon_list.add_child(button)


func _show_weapon(weapon: Dictionary) -> void:
	for child in details.get_children():
		child.queue_free()

	var heading := Label.new()
	heading.text = str(weapon["name"])
	heading.add_theme_font_size_override("font_size", 27)
	heading.add_theme_color_override("font_color", Color("#ffb52e"))
	details.add_child(heading)

	_add_detail("Category", str(weapon["type"]))
	_add_detail("Damage", str(weapon["damage"]))
	_add_detail("Range", str(weapon["range"]))
	_add_detail("Fire Rate", str(weapon["rate"]))
	_add_detail("Accuracy", str(weapon["accuracy"]))
	_add_detail("Magazine", str(weapon["magazine"]))
	_add_detail("Reload", str(weapon["reload"]) + " sec")


func _add_detail(label_text: String, value: String) -> void:
	var row := HBoxContainer.new()
	details.add_child(row)

	var label := Label.new()
	label.text = label_text
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(label)

	var result := Label.new()
	result.text = value
	result.add_theme_color_override(
		"font_color",
		Color("#ffb52e")
	)
	row.add_child(result)


func _go_back() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
