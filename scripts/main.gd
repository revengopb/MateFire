extends Control

const BG := Color("#171019")
const GOLD := Color("#ffc928")
const WHITE := Color("#fff4df")
const MUTED := Color("#bbaab0")

var status_label: Label


func _ready() -> void:
	_build_lobby()


func _clear_screen() -> void:
	for child in get_children():
		child.queue_free()


func _panel(parent: Control, pos: Vector2, size: Vector2,
		color: Color = Color("#29202a")) -> void:
	var panel := Panel.new()
	panel.position = pos
	panel.size = size

	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.border_color = Color("#72502e")
	style.set_border_width_all(1)
	style.set_corner_radius_all(6)

	panel.add_theme_stylebox_override("panel", style)
	parent.add_child(panel)


func _label(parent: Control, value: String, pos: Vector2,
		size: Vector2, font_size: int = 18,
		color: Color = WHITE) -> Label:
	var label := Label.new()
	label.text = value
	label.position = pos
	label.size = size
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	parent.add_child(label)
	return label


func _button(parent: Control, value: String, pos: Vector2,
		size: Vector2, callback: Callable,
		highlighted: bool = false) -> Button:
	var button := Button.new()
	button.text = value
	button.position = pos
	button.size = size
	button.add_theme_font_size_override("font_size", 16)

	var style := StyleBoxFlat.new()
	style.bg_color = GOLD if highlighted else Color("#382a30")
	style.border_color = Color("#ff8a18")
	style.set_border_width_all(1)
	style.set_corner_radius_all(5)

	button.add_theme_stylebox_override("normal", style)
	button.add_theme_color_override(
		"font_color", Color("#24150c") if highlighted else WHITE
	)
	button.pressed.connect(callback)
	parent.add_child(button)
	return button


func _build_lobby() -> void:
	_clear_screen()

	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var profile: MateFireProfile = MateGame.profile

	_panel(self, Vector2(0, 0), Vector2(1280, 62),
		Color("#17131d"))

	_label(self, "MATE FIRE", Vector2(18, 5),
		Vector2(220, 48), 30, GOLD)

	_label(self, "GOLD  " + str(profile.gold),
		Vector2(835, 8), Vector2(140, 42), 17, GOLD)

	_label(self, "DIAMONDS  " + str(profile.diamonds),
		Vector2(985, 8), Vector2(175, 42), 17,
		Color("#5adfff"))

	_button(self, "SETTINGS", Vector2(1165, 10),
		Vector2(100, 40), _open_settings)

	_panel(self, Vector2(0, 70), Vector2(195, 590))
	_label(self, "MENU", Vector2(15, 78),
		Vector2(165, 35), 20, GOLD)

	var menu := [
		"PROFILE", "COLLECTION", "VAULT", "BOOYAH PASS",
		"MISSIONS", "EVENTS", "STORE", "EMOTES", "RANK",
		"CUSTOM ROOM"
	]

	for i in range(menu.size()):
		_button(self, menu[i],
			Vector2(10, 115 + i * 52),
			Vector2(175, 43),
			_open_page.bind(menu[i]))

	_panel(self, Vector2(205, 70), Vector2(460, 590),
		Color("#39282d"))

	_label(self, "MATE FIRE BATTLEFIELD",
		Vector2(225, 78), Vector2(400, 35), 18, GOLD)

	_create_3d_character()

	_button(self, "EMOTES", Vector2(225, 585),
		Vector2(125, 42), _open_page.bind("EMOTES"))

	_button(self, "OUTFIT", Vector2(360, 585),
		Vector2(125, 42), _open_page.bind("COLLECTION"))

	_panel(self, Vector2(675, 70), Vector2(310, 590))
	_label(self, "GAME MODES", Vector2(695, 80),
		Vector2(270, 35), 22, GOLD)

	var modes := MateFireGameModes.get_all_modes()

	for i in range(modes.size()):
		var mode: String = modes[i]
		_button(self, mode,
			Vector2(695, 125 + i * 58),
			Vector2(270, 48),
			_select_mode.bind(mode),
			mode == MateGame.selected_mode)

	_panel(self, Vector2(995, 70), Vector2(285, 590))
	_label(self, "PLAYER PROFILE", Vector2(1010, 80),
		Vector2(250, 32), 20, GOLD)

	_panel(self, Vector2(1015, 125),
		Vector2(80, 80), Color("#55304d"))

	_label(self, "MF", Vector2(1030, 140),
		Vector2(50, 50), 28, WHITE)

	_panel(self, Vector2(1080, 117),
		Vector2(35, 35), Color("#a87912"))

	_label(self, "V", Vector2(1085, 116),
		Vector2(25, 32), 22, GOLD)

	_label(self, profile.nickname, Vector2(1120, 125),
		Vector2(145, 28), 21, WHITE)

	_label(self, "UID: " + profile.player_uid,
		Vector2(1120, 157), Vector2(150, 25), 12, MUTED)

	_label(self, "LEVEL " + str(profile.level),
		Vector2(1015, 220), Vector2(120, 28), 19, GOLD)

	_label(self, "XP: " + str(profile.xp) + " / 1000",
		Vector2(1015, 250), Vector2(230, 25), 14, WHITE)

	var xp_bg := ColorRect.new()
	xp_bg.position = Vector2(1015, 280)
	xp_bg.size = Vector2(245, 10)
	xp_bg.color = Color("#55464d")
	add_child(xp_bg)

	var xp_fill := ColorRect.new()
	xp_fill.position = Vector2(1015, 280)
	xp_fill.size = Vector2(245.0 * profile.xp / 1000.0, 10)
	xp_fill.color = GOLD
	add_child(xp_fill)

	_label(self, "SPECIAL BADGES",
		Vector2(1015, 310), Vector2(230, 28), 17, GOLD)

	var badges := ["V", "PRO", "C", "FF MOD"]
	var badge_colors := [
		GOLD, Color("#ffc928"),
		Color("#36d9ed"), Color("#ff4545")
	]

	for i in range(4):
		var x := 1015 + (i % 2) * 120
		var y := 345 + int(i / 2) * 65
		_panel(self, Vector2(x, y), Vector2(110, 52))
		_label(self, badges[i], Vector2(x + 5, y + 5),
			Vector2(100, 40), 18, badge_colors[i])

	_label(self, "CURRENT MODE",
		Vector2(1015, 490), Vector2(230, 25), 15, GOLD)

	_label(self, MateGame.selected_mode,
		Vector2(1015, 518), Vector2(245, 30), 18, WHITE)

	_label(self, "RANK: " + MateGame.get_current_rank(),
		Vector2(1015, 545), Vector2(245, 25), 15, GOLD)

	_button(self, "RANK DETAILS",
		Vector2(1015, 575), Vector2(245, 38),
		_open_page.bind("RANK"))

	_panel(self, Vector2(205, 670),
		Vector2(1075, 45), Color("#211820"))

	_label(self, "SELECTED: " + MateGame.selected_mode,
		Vector2(225, 674), Vector2(480, 35), 17, GOLD)

	_button(self, "PLAY", Vector2(1080, 668),
		Vector2(180, 48), _play, true)

	status_label = _label(self, "Welcome to Mate Fire!",
		Vector2(215, 635), Vector2(700, 28), 14, MUTED)


func _create_3d_character() -> void:
	var holder := SubViewportContainer.new()
	holder.position = Vector2(210, 115)
	holder.size = Vector2(450, 460)
	holder.stretch = true
	holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(holder)

	var viewport := SubViewport.new()
	viewport.size = Vector2i(450, 460)
	viewport.transparent_bg = true
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	holder.add_child(viewport)

	var world := Node3D.new()
	viewport.add_child(world)

	var camera := Camera3D.new()
	camera.position = Vector3(0, 1.5, 5.8)
	camera.look_at(Vector3(0, 1.2, 0))
	camera.current = true
	world.add_child(camera)

	var light := DirectionalLight3D.new()
	light.rotation_degrees = Vector3(-35, -25, 0)
	light.light_energy = 1.4
	world.add_child(light)

	var body := StandardMaterial3D.new()
	body.albedo_color = Color("#202b45")

	var skin := StandardMaterial3D.new()
	skin.albedo_color = Color("#c98b65")

	var pants := StandardMaterial3D.new()
	pants.albedo_color = Color("#17151b")

	var hair := StandardMaterial3D.new()
	hair.albedo_color = Color("#e8e6ef")

	_add_capsule(world, Vector3(0, 1.45, 0),
		0.38, 0.85, body)
	_add_sphere(world, Vector3(0, 2.25, 0), 0.28, skin)
	_add_sphere(world, Vector3(0, 2.43, -0.03), 0.29, hair)

	_add_capsule(world, Vector3(-0.22, 0.55, 0),
		0.14, 0.95, pants)
	_add_capsule(world, Vector3(0.22, 0.55, 0),
		0.14, 0.95, pants)

	_add_capsule(world, Vector3(-0.48, 1.48, 0),
		0.12, 0.72, skin)
	_add_capsule(world, Vector3(0.48, 1.48, 0),
		0.12, 0.72, skin)


func _add_capsule(parent: Node3D, pos: Vector3,
		radius: float, height: float, material: Material) -> void:
	var instance := MeshInstance3D.new()
	var mesh := CapsuleMesh.new()
	mesh.radius = radius
	mesh.height = height
	instance.mesh = mesh
	instance.position = pos
	instance.material_override = material
	parent.add_child(instance)


func _add_sphere(parent: Node3D, pos: Vector3,
		radius: float, material: Material) -> void:
	var instance := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	instance.mesh = mesh
	instance.position = pos
	instance.material_override = material
	parent.add_child(instance)


func _select_mode(mode: String) -> void:
	MateGame.select_mode(mode)
	_build_lobby()


func _open_page(page: String) -> void:
	if page == "RANK":
		_show_rank_page()
	else:
		_show_simple_page(page)


func _show_simple_page(page: String) -> void:
	_clear_screen()

	var bg := ColorRect.new()
	bg.color = BG
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	_label(self, "MATE FIRE", Vector2(35, 20),
		Vector2(300, 55), 32, GOLD)

	_label(self, page, Vector2(35, 120),
		Vector2(500, 55), 30, WHITE)

	var message := "This screen is part of the Mate Fire prototype."

	if page == "CUSTOM ROOM":
		message = "Create a room or join a friend's room."
	elif page == "EMOTES":
		message = "Unlocked emotes: " + ", ".join(
			MateFireEmoteSystem.get_unlocked_emotes(
				MateGame.profile.level
			)
		)
	elif page == "COLLECTION":
		message = "Your outfits and collection will appear here."
	elif page == "VAULT":
		message = "Your items and rewards will appear here."
	elif page == "PROFILE":
		message = "Nickname: " + MateGame.profile.nickname
		message += "\nUID: " + MateGame.profile.player_uid
		message += "\nLevel: " + str(MateGame.profile.level)
	elif page == "SETTINGS":
		message = "Mate Fire settings."

	_label(self, message, Vector2(35, 195),
		Vector2(850, 100), 19, MUTED)

	if page == "CUSTOM ROOM":
		_button(self, "CREATE ROOM",
			Vector2(35, 300), Vector2(220, 60),
			_create_room, true)

		_button(self, "JOIN ROOM",
			Vector2(275, 300), Vector2(220, 60),
			_join_room)

	_button(self, "BACK TO LOBBY",
		Vector2(35, 620), Vector2(230, 55),
		_build_lobby)


func _show_rank_page() -> void:
	_clear_screen()

	var bg := ColorRect.new()
	bg.color = BG
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	_label(self, "MATE FIRE - RANK SYSTEM",
		Vector2(35, 25), Vector2(650, 50), 30, GOLD)

	_button(self, "BR RANK",
		Vector2(35, 105), Vector2(180, 50),
		_show_br_rank, MateGame.selected_mode == "BR Ranked")

	_button(self, "CS RANK",
		Vector2(230, 105), Vector2(180, 50),
		_show_cs_rank, MateGame.selected_mode == "CS Ranked")

	var points := MateGame.profile.br_rank_points
	if MateGame.selected_mode == "CS Ranked":
		points = MateGame.profile.cs_rank_points

	var ranks := MateFireRankSystem.get_rank_list()

	for i in range(ranks.size()):
		var col := i % 2
		var row := int(i / 2)
		var x := 35 + col * 400
		var y := 190 + row * 75

		_panel(self, Vector2(x, y), Vector2(360, 60))

		_label(self, str(i + 1) + ". " + ranks[i],
			Vector2(x + 15, y + 5),
			Vector2(330, 50), 20, GOLD)

	_label(self, "CURRENT RANK\n" +
		MateFireRankSystem.get_rank(points) +
		"\nPOINTS: " + str(points),
		Vector2(850, 200), Vector2(350, 120), 20, WHITE)

	_button(self, "BACK TO LOBBY",
		Vector2(35, 625), Vector2(220, 55),
		_build_lobby)


func _show_br_rank() -> void:
	MateGame.select_mode("BR Ranked")
	_show_rank_page()


func _show_cs_rank() -> void:
	MateGame.select_mode("CS Ranked")
	_show_rank_page()


func _create_room() -> void:
	MateGame.create_custom_room("Mate Fire Room")
	_show_room_message(
		"Local room created. Online multiplayer is not connected."
	)


func _join_room() -> void:
	_show_room_message(
		"Online room joining is not connected yet."
	)


func _show_room_message(message: String) -> void:
	_show_simple_page("CUSTOM ROOM")
	_label(self, message, Vector2(35, 410),
		Vector2(850, 50), 18, GOLD)


func _open_settings() -> void:
	_show_simple_page("SETTINGS")


func _play() -> void:
	_show_simple_page(MateGame.selected_mode)
