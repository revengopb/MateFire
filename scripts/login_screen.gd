extends Control

const BG := Color("#171019")
const GOLD := Color("#ffc928")
const WHITE := Color("#fff4df")
const PANEL := Color("#29202a")

var login_system := MateFireLoginSystem.new()
var nickname_input: LineEdit
var status_label: Label


func _ready() -> void:
	_build_screen()


func _build_screen() -> void:
	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var title := Label.new()
	title.text = "MATE FIRE"
	title.position = Vector2(0, 145)
	title.size = Vector2(1280, 80)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 58)
	title.add_theme_color_override("font_color", GOLD)
	add_child(title)

	var subtitle := Label.new()
	subtitle.text = "WELCOME TO THE BATTLE"
	subtitle.position = Vector2(0, 225)
	subtitle.size = Vector2(1280, 40)
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 20)
	subtitle.add_theme_color_override("font_color", WHITE)
	add_child(subtitle)

	var panel := Panel.new()
	panel.position = Vector2(390, 300)
	panel.size = Vector2(500, 340)

	var style := StyleBoxFlat.new()
	style.bg_color = PANEL
	style.border_color = Color("#72502e")
	style.set_border_width_all(2)
	style.set_corner_radius_all(10)
	panel.add_theme_stylebox_override("panel", style)
	add_child(panel)

	var heading := Label.new()
	heading.text = "PLAYER LOGIN"
	heading.position = Vector2(410, 320)
	heading.size = Vector2(460, 40)
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 25)
	heading.add_theme_color_override("font_color", GOLD)
	add_child(heading)

	nickname_input = LineEdit.new()
	nickname_input.position = Vector2(445, 380)
	nickname_input.size = Vector2(390, 48)
	nickname_input.placeholder_text = "Enter your nickname"
	nickname_input.max_length = 16
	nickname_input.add_theme_font_size_override("font_size", 18)
	add_child(nickname_input)

	_make_button("CONTINUE AS GUEST",
		Vector2(445, 445), Vector2(390, 48),
		_guest_login, true)

	_make_button("GOOGLE LOGIN",
		Vector2(445, 505), Vector2(185, 42),
		_google_login)

	_make_button("FACEBOOK LOGIN",
		Vector2(650, 505), Vector2(185, 42),
		_facebook_login)

	status_label = Label.new()
	status_label.position = Vector2(350, 665)
	status_label.size = Vector2(580, 35)
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status_label.add_theme_color_override("font_color", GOLD)
	status_label.add_theme_font_size_override("font_size", 16)
	add_child(status_label)


func _make_button(
	text_value: String,
	pos: Vector2,
	button_size: Vector2,
	callback: Callable,
	highlighted: bool = false
) -> void:
	var button := Button.new()
	button.text = text_value
	button.position = pos
	button.size = button_size
	button.add_theme_font_size_override("font_size", 16)

	var style := StyleBoxFlat.new()
	style.bg_color = GOLD if highlighted else Color("#49333a")
	style.border_color = Color("#ff8a18")
	style.set_border_width_all(1)
	style.set_corner_radius_all(5)

	button.add_theme_stylebox_override("normal", style)
	button.add_theme_color_override(
		"font_color",
		Color("#24150c") if highlighted else WHITE
	)

	button.pressed.connect(callback)
	add_child(button)


func _guest_login() -> void:
	var nickname := nickname_input.text.strip_edges()

	if nickname.is_empty():
		nickname = "PLAYER"

	login_system.guest_login(nickname)
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _google_login() -> void:
	status_label.text = "Google authentication is not connected yet."


func _facebook_login() -> void:
	status_label.text = "Facebook authentication is not connected yet."
