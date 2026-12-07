extends Control

var selected_mode: Dictionary = {}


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
	layout.add_theme_constant_override("separation", 14)
	margin.add_child(layout)

	var header := HBoxContainer.new()
	layout.add_child(header)

	var title := Label.new()
	title.text = "SELECT GAME MODE"
	title.add_theme_font_size_override("font_size", 28)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)

	var back := Button.new()
	back.text = "BACK"
	back.pressed.connect(func():
		get_tree().change_scene_to_file("res://scenes/main.tscn")
	)
	header.add_child(back)

	var modes := MateFireGameModes.get_modes()

	for mode in modes:
		var mode_data: Dictionary = mode
		var button := Button.new()
		button.text = str(mode_data.get("name", "Game Mode"))
		button.custom_minimum_size.y = 55
		button.pressed.connect(func():
			_select_mode(mode_data)
		)
		layout.add_child(button)


func _select_mode(mode: Dictionary) -> void:
	selected_mode = mode

	var dialog := AcceptDialog.new()
	dialog.title = str(mode.get("name", "Game Mode"))
	dialog.dialog_text = str(
		mode.get("description", "Selected game mode.")
	) + "\n\nThis is currently a local prototype."
	add_child(dialog)
	dialog.popup_centered()
