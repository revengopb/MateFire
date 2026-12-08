
extends Control

var map_name_input: LineEdit
var description_input: LineEdit
var status_label: Label
var maps_list: VBoxContainer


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
	layout.add_theme_constant_override("separation", 12)
	margin.add_child(layout)

	var title := Label.new()
	title.text = "MATE FIRE CRAFTLAND"
	title.add_theme_font_size_override("font_size", 28)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(title)

	map_name_input = LineEdit.new()
	map_name_input.placeholder_text = "Enter your map name"
	layout.add_child(map_name_input)

	description_input = LineEdit.new()
	description_input.placeholder_text = "Describe your map"
	layout.add_child(description_input)

	var create_button := Button.new()
	create_button.text = "CREATE MAP"
	create_button.custom_minimum_size.y = 48
	create_button.pressed.connect(_create_map)
	layout.add_child(create_button)

	status_label = Label.new()
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(status_label)

	var heading := Label.new()
	heading.text = "COMMUNITY MAPS"
	heading.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(heading)

	maps_list = VBoxContainer.new()
	layout.add_child(maps_list)

	var back := Button.new()
	back.text = "BACK TO LOBBY"
	back.pressed.connect(func():
		get_tree().change_scene_to_file("res://scenes/main.tscn")
	)
	layout.add_child(back)

	_refresh_maps()


func _create_map() -> void:
	var map_name := map_name_input.text.strip_edges()
	if map_name.is_empty():
		status_label.text = "Enter a map name."
		return

	var map_data: Dictionary = MateGame.craftland.create_map(
		map_name,
		MateGame.profile.nickname,
		description_input.text.strip_edges()
	)

	if map_data.is_empty():
		status_label.text = "Map could not be created."
		return

	MateGame.craftland.publish_map(str(map_data.get("id", "")))
	status_label.text = "Map created: %s" % str(map_data.get("name", map_name))
	map_name_input.clear()
	description_input.clear()
	_refresh_maps()


func _refresh_maps() -> void:
	for child in maps_list.get_children():
		child.queue_free()

	for map_data in MateGame.craftland.get_published_maps():
		var data: Dictionary = map_data
		var row := HBoxContainer.new()
		maps_list.add_child(row)

		var label := Label.new()
		label.text = "%s  |  Views: %s  |  Likes: %s" % [
			str(data.get("name", "Map")),
			str(data.get("views", 0)),
			str(data.get("likes", 0))
		]
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(label)

		var like_button := Button.new()
		like_button.text = "LIKE"
		like_button.pressed.connect(func():
			MateGame.craftland.add_like(str(data.get("id", "")))
			_refresh_maps()
		)
		row.add_child(like_button)
