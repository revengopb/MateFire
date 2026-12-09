extends Control

const BG := Color("#10151b")
const PANEL := Color("#202a32")
const GOLD := Color("#ffc52e")
const ORANGE := Color("#ff7a18")
const WHITE := Color("#f4f1e8")
const MUTED := Color("#a5adb3")

var selected_mode := "BR Classic"
var mode_label: Label


func _ready() -> void:
	_build_lobby()


func _build_lobby() -> void:
	for child in get_children():
		child.queue_free()

	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	_add_rect(0, 0, 1280, 720, Color("#111922"))
	_add_rect(0, 0, 1280, 5, GOLD)

	# Background scenery
	_add_rect(220, 100, 1060, 520, Color("#18232b"))
	_add_rect(220, 470, 1060, 150, Color("#26302f"))
	_add_rect(220, 590, 1060, 130, Color("#111820"))

	_add_polygon(PackedVector2Array([
		Vector2(220, 470), Vector2(410, 240),
		Vector2(570, 470)
	]), Color("#202d32"))

	_add_polygon(PackedVector2Array([
		Vector2(430, 470), Vector2(700, 200),
		Vector2(940, 470)
	]), Color("#26363a"))

	_add_polygon(PackedVector2Array([
		Vector2(820, 470), Vector2(1050, 270),
		Vector2(1280, 470)
	]), Color("#1c2b31"))

	# Top bar
	_add_rect(0, 5, 1280, 78, Color("#171f27"))
	_add_label("MATE FIRE", 25, 15, 260, 42, 31, GOLD)
	_add_label("SEASON 01", 28, 52, 200, 20, 12, MUTED)

	_add_label("LV. %d" % MateGame.profile.level,
		820, 25, 100, 30, 18, WHITE)

	_add_label("GOLD  %s" % str(MateGame.profile.gold),
		930, 25, 150, 30, 16, GOLD)

	_add_label("DIAMONDS  %s" % str(MateGame.profile.diamonds),
		1080, 25, 180, 30, 15, Color("#65d9ff"))

	# Left navigation
	_add_rect(0, 83, 205, 637, Color("#151e26"))
	_add_label("MAIN MENU", 22, 105, 170, 25, 15, GOLD)

	_add_nav_button("PROFILE", 22, 145, "res://scenes/stats_screen.tscn")
	_add_nav_button("CHARACTERS", 22, 200, "res://scenes/character_screen.tscn")
	_add_nav_button("WEAPON VAULT", 22, 255, "res://scenes/weapon_screen.tscn")
	_add_nav_button("STORE", 22, 310, "res://scenes/shop_screen.tscn")
	_add_nav_button("INVENTORY", 22, 365, "res://scenes/inventory_screen.tscn")
	_add_nav_button("BOOYAH PASS", 22, 420, "res://scenes/booyah_pass_screen.tscn")
	_add_nav_button("EVENTS", 22, 475, "res://scenes/missions_screen.tscn")
	_add_nav_button("GUILDS", 22, 530, "res://scenes/guild_screen.tscn")
	_add_nav_button("FRIENDS", 22, 585, "res://scenes/friends_screen.tscn")
	_add_nav_button("SETTINGS", 22, 640, "res://scenes/settings_screen.tscn")

	# Character showcase
	_add_rect(225, 95, 1035, 500, Color("#202d33"))
	_add_label("BATTLE ROYALE", 255, 112, 300, 32, 22, WHITE)
	_add_label("THE BATTLE STARTS HERE", 255, 145, 350, 24, 13, MUTED)

	_add_character_placeholder()

	_add_label("YOUR CHARACTER", 720, 180, 300, 30, 18, GOLD)
	_add_label("READY FOR BATTLE", 720, 215, 300, 25, 14, WHITE)
	_add_rect(720, 260, 270, 3, ORANGE)
	_add_label("Choose your mode and enter the battlefield.",
		720, 280, 420, 55, 16, WHITE)

	# Mode selection
	_add_rect(225, 605, 1035, 105, Color("#151e26"))
	_add_label("SELECT MODE", 245, 615, 180, 25, 14, GOLD)

	mode_label = _add_label(selected_mode, 245, 650, 220, 35, 19, WHITE)

	_add_mode_button("BR RANKED", 470, 638)
	_add_mode_button("BR CLASSIC", 610, 638)
	_add_mode_button("CLASH SQUAD", 750, 638)
	_add_mode_button("LONE WOLF", 890, 638)

	# Start button
	var start := Button.new()
	start.text = "START"
	start.position = Vector2(1080, 630)
	start.size = Vector2(155, 62)
	start.add_theme_font_size_override("font_size", 24)

	_style_button(start, GOLD, ORANGE, Color("#171717"))
	start.pressed.connect(_start_game)
	add_child(start)


func _add_rect(x: float, y: float, w: float, h: float, color: Color) -> void:
	var rect := ColorRect.new()
	rect.position = Vector2(x, y)
	rect.size = Vector2(w, h)
	rect.color = color
	add_child(rect)


func _add_label(text_value: String, x: float, y: float,
		w: float, h: float, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text_value
	label.position = Vector2(x, y)
	label.size = Vector2(w, h)
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	add_child(label)
	return label


func _add_polygon(points: PackedVector2Array, color: Color) -> void:
	var polygon := Polygon2D.new()
	polygon.polygon = points
	polygon.color = color
	add_child(polygon)


func _add_character_placeholder() -> void:
	_add_polygon(PackedVector2Array([
		Vector2(465, 235), Vector2(505, 190),
		Vector2(550, 235), Vector2(540, 275),
		Vector2(480, 275)
	]), Color("#d4b18a"))

	_add_polygon(PackedVector2Array([
		Vector2(465, 280), Vector2(550, 280),
		Vector2(590, 450), Vector2(430, 450)
	]), Color("#303c43"))

	_add_polygon(PackedVector2Array([
		Vector2(465, 290), Vector2(425, 390),
		Vector2(445, 405), Vector2(490, 320)
	]), Color("#3d484d"))

	_add_polygon(PackedVector2Array([
		Vector2(550, 290), Vector2(590, 390),
		Vector2(570, 405), Vector2(525, 320)
	]), Color("#3d484d"))

	_add_polygon(PackedVector2Array([
		Vector2(450, 445), Vector2(510, 445),
		Vector2(500, 555), Vector2(445, 555)
	]), Color("#20282e"))

	_add_polygon(PackedVector2Array([
		Vector2(510, 445), Vector2(570, 445),
		Vector2(585, 555), Vector2(520, 555)
	]), Color("#20282e"))

	_add_rect(440, 555, 65, 15, Color("#111820"))
	_add_rect(520, 555, 70, 15, Color("#111820"))


func _style_button(button: Button, normal_color: Color,
		border_color: Color, text_color: Color) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = normal_color
	normal.border_color = border_color
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(3)

	var hover := normal.duplicate()
	hover.bg_color = border_color

	var pressed := normal.duplicate()
	pressed.bg_color = Color("#d98b13")

	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_color_override("font_color", text_color)


func _add_nav_button(text_value: String, x: float, y: float,
		scene_path: String) -> void:
	var button := Button.new()
	button.text = text_value
	button.position = Vector2(x, y)
	button.size = Vector2(160, 43)
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.add_theme_font_size_override("font_size", 14)

	_style_button(button, PANEL, Color("#38454d"), WHITE)

	button.pressed.connect(
		func():
			if ResourceLoader.exists(scene_path):
				get_tree().change_scene_to_file(scene_path)
			else:
				push_warning("Scene not found: " + scene_path)
	)

	add_child(button)


func _add_mode_button(text_value: String, x: float, y: float) -> void:
	var button := Button.new()
	button.text = text_value
	button.position = Vector2(x, y)
	button.size = Vector2(130, 42)
	button.add_theme_font_size_override("font_size", 12)

	_style_button(button, PANEL, GOLD, WHITE)
	button.pressed.connect(func(): _select_mode(text_value))
	add_child(button)


func _select_mode(mode: String) -> void:
	match mode:
		"BR RANKED":
			selected_mode = "BR Ranked"
		"BR CLASSIC":
			selected_mode = "BR Classic"
		"CLASH SQUAD":
			selected_mode = "Clash Squad"
		"LONE WOLF":
			selected_mode = "Lone Wolf"
		_:
			selected_mode = mode

	mode_label.text = selected_mode


func _start_game() -> void:
	var accepted: bool = MateGame.select_mode(selected_mode)

	if not accepted:
		push_warning("Invalid game mode: " + selected_mode)
		return

	var target_scene := "res://scenes/game_modes_screen.tscn"

	if ResourceLoader.exists(target_scene):
		get_tree().change_scene_to_file(target_scene)
	else:
		push_warning("Game modes screen scene not found: " + target_scene)
