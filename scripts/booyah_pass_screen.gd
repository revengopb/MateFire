extends Control


func _ready() -> void:
	var bg := ColorRect.new()
	bg.color = Color("#171717")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 24)
	margin.add_theme_constant_override("margin_bottom", 24)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 12)
	margin.add_child(layout)

	var title := Label.new()
	title.text = "ELITE PASS"
	title.add_theme_font_size_override("font_size", 36)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(title)

	var season := Label.new()
	season.text = "SEASON 01"
	season.add_theme_font_size_override("font_size", 18)
	season.add_theme_color_override("font_color", Color("#ffffff"))
	layout.add_child(season)

	var info := Label.new()
	info.text = "Complete missions, earn Elite Pass XP and unlock exclusive rewards."
	info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(info)

	var progress := Label.new()
	progress.text = "ELITE PASS LEVEL 1 / 50"
	progress.add_theme_font_size_override("font_size", 22)
	progress.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(progress)

	var back := Button.new()
	back.text = "BACK TO LOBBY"
	back.pressed.connect(
		func():
			get_tree().change_scene_to_file("res://scenes/main.tscn")
	)
	layout.add_child(back)
