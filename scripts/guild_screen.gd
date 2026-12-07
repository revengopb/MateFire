extends Control

var guild_system := MateFireGuildSystem.new()
var name_input: LineEdit
var tag_input: LineEdit
var description_input: LineEdit
var code_input: LineEdit
var status_label: Label
var details_label: Label

func _ready() -> void:
	_build_screen()
	_refresh()

func _build_screen() -> void:
	var bg := ColorRect.new()
	bg.color = Color("#171717")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_bottom", 22)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 10)
	margin.add_child(layout)

	var title := Label.new()
	title.text = "MATE FIRE GUILDS"
	title.add_theme_font_size_override("font_size", 28)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(title)

	details_label = Label.new()
	details_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(details_label)

	var create_title := Label.new()
	create_title.text = "CREATE GUILD"
	create_title.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(create_title)

	name_input = LineEdit.new()
	name_input.placeholder_text = "Guild name"
	layout.add_child(name_input)

	tag_input = LineEdit.new()
	tag_input.placeholder_text = "Guild tag (up to 5 characters)"
	layout.add_child(tag_input)

	description_input = LineEdit.new()
	description_input.placeholder_text = "Guild description"
	layout.add_child(description_input)

	var create_button := Button.new()
	create_button.text = "CREATE GUILD"
	create_button.pressed.connect(_create_guild)
	layout.add_child(create_button)

	var join_title := Label.new()
	join_title.text = "JOIN GUILD"
	join_title.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(join_title)

	code_input = LineEdit.new()
	code_input.placeholder_text = "Enter 6-digit guild code"
	layout.add_child(code_input)

	var join_button := Button.new()
	join_button.text = "JOIN"
	join_button.pressed.connect(_join_guild)
	layout.add_child(join_button)

	var leave_button := Button.new()
	leave_button.text = "LEAVE GUILD"
	leave_button.pressed.connect(_leave_guild)
	layout.add_child(leave_button)

	status_label = Label.new()
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(status_label)

	var back := Button.new()
	back.text = "BACK TO LOBBY"
	back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/main.tscn"))
	layout.add_child(back)

func _create_guild() -> void:
	var result: Dictionary = guild_system.create_guild(
		name_input.text, tag_input.text, description_input.text
	)
	status_label.text = str(result.get("message", "Unable to create guild."))
	_refresh()

func _join_guild() -> void:
	var result: Dictionary = guild_system.join_guild(code_input.text.strip_edges())
	status_label.text = str(result.get("message", "Unable to join guild."))
	_refresh()

func _leave_guild() -> void:
	var result: Dictionary = guild_system.leave_guild()
	status_label.text = str(result.get("message", "Unable to leave guild."))
	_refresh()

func _refresh() -> void:
	var guild: Dictionary = guild_system.get_current_guild()
	if guild.is_empty():
		details_label.text = "You are not currently in a guild. Create one or join using a guild code."
	else:
		details_label.text = "TAG: [%s] %s\nGuild code: %s\nLeader: %s\nLevel: %s\nMembers: %s\n%s" % [
			str(guild.get("tag", "")),
			str(guild.get("name", "")),
			str(guild.get("id", "")),
			str(guild.get("leader", "")),
			str(guild.get("level", 1)),
			", ".join(guild.get("members", [])),
			str(guild.get("description", ""))
		]
