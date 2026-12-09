extends Control

const BG := Color("#171019")
const PANEL := Color("#251d25")
const GOLD := Color("#ffc928")
const WHITE := Color("#fff4df")
const MUTED := Color("#b8aeb8")

var nickname_input: LineEdit
var message_label: Label


func _ready() -> void:
	_build_screen()


func _build_screen() -> void:
	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(420, 440)
	panel.add_theme_stylebox_override("panel", _make_panel_style())
	center.add_child(panel)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 16)
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.add_child(content)

	var title := Label.new()
	title.text = "MATE FIRE"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 42)
	title.add_theme_color_override("font_color", GOLD)
	content.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "BATTLE ROYALE"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 16)
	subtitle.add_theme_color_override("font_color", WHITE)
	content.add_child(subtitle)

	var spacer := Control.new()
	spacer.custom_minimum_size.y = 18
	content.add_child(spacer)

	var welcome := Label.new()
	welcome.text = "WELCOME, SURVIVOR"
	welcome.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	welcome.add_theme_font_size_override("font_size", 22)
	welcome.add_theme_color_override("font_color", WHITE)
	content.add_child(welcome)

	var description := Label.new()
	description.text = "Enter your nickname to continue"
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.add_theme_font_size_override("font_size", 14)
	description.add_theme_color_override("font_color", MUTED)
	content.add_child(description)

	nickname_input = LineEdit.new()
	nickname_input.placeholder_text = "Enter nickname"
	nickname_input.max_length = 16
	nickname_input.custom_minimum_size.y = 48
	nickname_input.add_theme_font_size_override("font_size", 18)
	content.add_child(nickname_input)

	var guest_button := Button.new()
	guest_button.text = "PLAY AS GUEST"
	guest_button.custom_minimum_size.y = 54
	guest_button.add_theme_font_size_override("font_size", 20)
	guest_button.add_theme_color_override("font_color", BG)
	guest_button.add_theme_stylebox_override("normal", _make_button_style(GOLD))
	guest_button.add_theme_stylebox_override("hover", _make_button_style(Color("#ffe06b")))
	guest_button.add_theme_stylebox_override("pressed", _make_button_style(Color("#dca900")))
	guest_button.pressed.connect(_on_guest_pressed)
	content.add_child(guest_button)

	message_label = Label.new()
	message_label.text = "Guest account saves on this device."
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message_label.add_theme_font_size_override("font_size", 13)
	message_label.add_theme_color_override("font_color", MUTED)
	content.add_child(message_label)

	var footer := Label.new()
	footer.text = "MATE FIRE • ORIGINAL BATTLE ROYALE"
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_font_size_override("font_size", 11)
	footer.add_theme_color_override("font_color", MUTED)
	content.add_child(footer)


func _on_guest_pressed() -> void:
	var nickname := nickname_input.text.strip_edges()

	if nickname.is_empty():
		nickname = "PLAYER"

	var login := MateFireLoginSystem.new()

	if login.guest_login(nickname):
		if MateGame.profile != null:
			MateGame.profile.nickname = login.player_name

		get_tree().change_scene_to_file("res://scenes/main.tscn")
	else:
		message_label.text = "Login could not be saved. Please try again."
		message_label.add_theme_color_override("font_color", Color("#ff7777"))


func _make_panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = PANEL
	style.border_color = GOLD
	style.set_border_width_all(2)
	style.set_corner_radius_all(12)
	style.content_margin_left = 28
	style.content_margin_right = 28
	style.content_margin_top = 28
	style.content_margin_bottom = 28
	return style


func _make_button_style(color: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.set_corner_radius_all(8)
	style.content_margin_left = 12
	style.content_margin_right = 12
	return style
