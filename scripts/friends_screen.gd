extends Control

func _ready() -> void:
	_build()

func _build() -> void:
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
	title.text = "FRIENDS"
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(title)
	var note := Label.new()
	note.text = "Friends and requests are currently a local prototype. Online invites need a backend."
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(note)
	var name_input := LineEdit.new()
	name_input.placeholder_text = "Player nickname"
	layout.add_child(name_input)
	var add_button := Button.new()
	add_button.text = "ADD FRIEND (LOCAL DEMO)"
	add_button.pressed.connect(func():
		var result = MateGame.friends.add_friend(name_input.text.strip_edges())
		note.text = str(result.get("message", "Friend list updated."))
	)
	layout.add_child(add_button)
	var list_label := Label.new()
	list_label.text = "Your friends: " + str(MateGame.friends.get_friends())
	list_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(list_label)
	var back := Button.new()
	back.text = "BACK TO LOBBY"
	back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/main.tscn"))
	layout.add_child(back)
