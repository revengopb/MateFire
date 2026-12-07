extends Control

const BG := Color("#160b12")
const RED := Color("#e63b32")
const GOLD := Color("#ffb347")
const MUTED := Color("#c7aeb5")

var content: VBoxContainer
var status_label: Label


func _ready() -> void:
	_build_background()
	_show_splash()


func _build_background() -> void:
	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var upper_glow := ColorRect.new()
	upper_glow.color = Color(0.55, 0.08, 0.10, 0.20)
	upper_glow.position = Vector2(-90, 90)
	upper_glow.size = Vector2(900, 360)
	upper_glow.rotation = deg_to_rad(-12)
	upper_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(upper_glow)

	var lower_glow := ColorRect.new()
	lower_glow.color = Color(1.0, 0.35, 0.08, 0.12)
	lower_glow.position = Vector2(-80, 920)
	lower_glow.size = Vector2(900, 120)
	lower_glow.rotation = deg_to_rad(-14)
	lower_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(lower_glow)


func _clear_content() -> void:
	if is_instance_valid(content):
		content.queue_free()


func _make_root() -> VBoxContainer:
	_clear_content()

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 38)
	margin.add_theme_constant_override("margin_right", 38)
	margin.add_theme_constant_override("margin_top", 42)
	margin.add_theme_constant_override("margin_bottom", 42)
	add_child(margin)

	content = VBoxContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 18)
	margin.add_child(content)
	return content


func _make_label(value: String, font_size: int, color: Color = Color.WHITE) -> Label:
	var label := Label.new()
	label.text = value
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return label


func _show_splash() -> void:
	var box := _make_root()
	box.add_child(_make_label("L T M A T E E E E", 24, GOLD))
	box.add_child(_make_label("P R E S E N T S", 15, MUTED))

	var spacer := Control.new()
	spacer.custom_minimum_size.y = 90
	box.add_child(spacer)

	var title := _make_label("MATE FIRE", 58, Color("#ff553f"))
	box.add_child(title)
	box.add_child(_make_label("THE CLASSIC BATTLE RETURNS", 16, GOLD))
	box.add_child(_make_label("ORIGINAL MOBILE BATTLE ROYALE", 12, MUTED))

	await get_tree().create_timer(2.0).timeout
	if is_inside_tree():
		_show_loading()


func _show_loading() -> void:
	var box := _make_root()
	box.add_child(_make_label("MATE FIRE", 46, Color("#ff553f")))
	box.add_child(_make_label("Preparing the battlefield...", 17, MUTED))

	var progress := ProgressBar.new()
	progress.custom_minimum_size = Vector2(0, 24)
	progress.max_value = 100
	progress.value = 0
	progress.show_percentage = true
	box.add_child(progress)

	for value in range(0, 101, 4):
		progress.value = value
		await get_tree().create_timer(0.045).timeout
		if not is_inside_tree():
			return

	_show_login()


func _style_button(button: Button, fill: Color) -> void:
	button.custom_minimum_size = Vector2(0, 60)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.add_theme_font_size_override("font_size", 18)
	button.add_theme_color_override("font_color", Color.WHITE)

	var normal := StyleBoxFlat.new()
	normal.bg_color = fill
	normal.corner_radius_top_left = 12
	normal.corner_radius_top_right = 12
	normal.corner_radius_bottom_left = 12
	normal.corner_radius_bottom_right = 12
	normal.content_margin_left = 12
	normal.content_margin_right = 12
	button.add_theme_stylebox_override("normal", normal)

	var hover := normal.duplicate()
	hover.bg_color = fill.lightened(0.12)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", hover)


func _add_login_button(box: VBoxContainer, title: String, fill: Color, callback: Callable) -> void:
	var button := Button.new()
	button.text = title
	_style_button(button, fill)
	button.pressed.connect(callback)
	box.add_child(button)


func _show_login() -> void:
	var box := _make_root()
	box.add_child(_make_label("MATE FIRE", 48, Color("#ff553f")))
	box.add_child(_make_label("WELCOME TO THE BATTLEFIELD", 15, GOLD))

	var gap := Control.new()
	gap.custom_minimum_size.y = 22
	box.add_child(gap)

	_add_login_button(box, "Continue with Google", Color("#4285f4"), _provider_notice.bind("Google"))
	_add_login_button(box, "Continue with Facebook", Color("#1877f2"), _provider_notice.bind("Facebook"))
	_add_login_button(box, "Continue with Apple", Color("#343434"), _provider_notice.bind("Apple"))
	_add_login_button(box, "Play as Guest", Color("#a52d27"), _guest_login)

	status_label = _make_label("Choose a sign-in method", 13, MUTED)
	box.add_child(status_label)
	box.add_child(_make_label(
		"Sign-in providers are demo buttons until authentication is connected.",
		10,
		MUTED
	))


func _provider_notice(provider: String) -> void:
	if is_instance_valid(status_label):
		status_label.text = provider + " login is not connected yet. Provider setup is a later milestone."


func _guest_login() -> void:
	var box := _make_root()
	box.add_child(_make_label("WELCOME, SOLDIER", 34, GOLD))
	box.add_child(_make_label("MATE FIRE", 48, Color("#ff553f")))
	box.add_child(_make_label("Guest prototype session started on this device.", 16, MUTED))
	box.add_child(_make_label("PLAYER ID: GUEST-0001", 18, Color.WHITE))
	box.add_child(_make_label(
		"This is a visual prototype. Online accounts, cloud saves, inventory and gameplay are not connected yet.",
		13,
		MUTED
	))
	_add_login_button(box, "Back to Login", Color("#a52d27"), _show_login)
