extends Control

var room_name_input: LineEdit
var password_input: LineEdit
var room_code_input: LineEdit
var map_select: OptionButton
var team_select: OptionButton
var status_label: Label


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
	title.text = "CUSTOM ROOM"
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(title)

	room_name_input = LineEdit.new()
	room_name_input.placeholder_text = "Room name"
	layout.add_child(room_name_input)

	password_input = LineEdit.new()
	password_input.placeholder_text = "Room password (optional)"
	password_input.secret = true
	layout.add_child(password_input)

	map_select = OptionButton.new()
	for map_name in MateFireGameModes.get_all_maps():
		map_select.add_item(str(map_name))
	layout.add_child(map_select)

	team_select = OptionButton.new()
	team_select.add_item("Solo")
	team_select.add_item("Duo")
	team_select.add_item("Squad")
	layout.add_child(team_select)

	var create_button := Button.new()
	create_button.text = "CREATE ROOM"
	create_button.custom_minimum_size.y = 50
	create_button.pressed.connect(_create_room)
	layout.add_child(create_button)

	room_code_input = LineEdit.new()
	room_code_input.placeholder_text = "Enter room code"
	layout.add_child(room_code_input)

	var join_button := Button.new()
	join_button.text = "JOIN ROOM"
	join_button.custom_minimum_size.y = 50
	join_button.pressed.connect(_join_room)
	layout.add_child(join_button)

	status_label = Label.new()
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(status_label)

	var back := Button.new()
	back.text = "BACK TO LOBBY"
	back.pressed.connect(func():
		get_tree().change_scene_to_file("res://scenes/main.tscn")
	)
	layout.add_child(back)


func _create_room() -> void:
	var room_name := room_name_input.text.strip_edges()
	if room_name.is_empty():
		status_label.text = "Enter a room name first."
		return

	var selected_map := str(map_select.get_item_text(map_select.selected))
	var selected_team := str(team_select.get_item_text(team_select.selected))
	var is_private := not password_input.text.is_empty()

	MateGame.custom_room.create_room(
		room_name,
		selected_map,
		selected_team,
		is_private,
		password_input.text
	)

	var room: Dictionary = MateGame.custom_room.get_room_info()
	status_label.text = "Room created!\nRoom code: %s\nLocal prototype only." % str(room.get("code", ""))
	room_code_input.text = str(room.get("code", ""))


func _join_room() -> void:
	var code := room_code_input.text.strip_edges()
	if code.is_empty():
		status_label.text = "Enter a room code."
		return

	var joined: bool = MateGame.custom_room.join_room(code, password_input.text)
	status_label.text = "Joined room!" if joined else "Room not found or password incorrect."
