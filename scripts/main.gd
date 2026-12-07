
extends Control

const BG := Color("#171019")
const DARK := Color("#211923")
const PANEL := Color("#30232b")
const GOLD := Color("#ffc928")
const ORANGE := Color("#ff8a18")
const WHITE := Color("#fff4df")
const MUTED := Color("#bbaab0")

var current_page := "PROFILE"
var level := 12
var xp := 3250
var xp_needed := 5000
var nickname := "KIRAN"
var player_uid := "MF-1000001"
var selected_badge := "V"
var status_label: Label


func _ready() -> void:
	_build_lobby()


func _clear_screen() -> void:
	for child in get_children():
		child.queue_free()


func _panel(parent: Control, rect: Rect2, color: Color) -> Panel:
	var p := Panel.new()
	p.position = rect.position
	p.size = rect.size
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.border_color = Color("#73502e")
	style.set_border_width_all(1)
	style.set_corner_radius_all(5)
	p.add_theme_stylebox_override("panel", style)
	parent.add_child(p)
	return p


func _label(parent: Control, value: String, pos: Vector2, size: Vector2,
	font_size: int = 18, color: Color = WHITE) -> Label:
	var l := Label.new()
	l.text = value
	l.position = pos
	l.size = size
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	parent.add_child(l)
	return l


func _button(parent: Control, value: String, rect: Rect2,
	callback: Callable, highlighted: bool = false) -> Button:
	var b := Button.new()
	b.text = value
	b.position = rect.position
	b.size = rect.size
	b.add_theme_font_size_override("font_size", 17)
	b.add_theme_color_override("font_color", Color("#24150c") if highlighted else WHITE)

	var normal := StyleBoxFlat.new()
	normal.bg_color = GOLD if highlighted else Color("#382a30")
	normal.set_corner_radius_all(4)
	normal.border_color = ORANGE if highlighted else Color("#72505a")
	normal.set_border_width_all(1)
	b.add_theme_stylebox_override("normal", normal)

	var hover := normal.duplicate()
	hover.bg_color = normal.bg_color.lightened(0.15)
	b.add_theme_stylebox_override("hover", hover)
	b.pressed.connect(callback)
	parent.add_child(b)
	return b


func _build_lobby() -> void:
	_clear_screen()

	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	# Top bar
	_panel(self, Rect2(0, 0, 1280, 62), Color("#17131d"))
	_label(self, "MATE FIRE", Vector2(18, 5), Vector2(205, 48), 30, GOLD)
	_label(self, "GOLD  12,500", Vector2(835, 8), Vector2(135, 42), 17, GOLD)
	_label(self, "DIAMONDS  500", Vector2(990, 8), Vector2(160, 42), 17, Color("#5adfff"))
	_button(self, "⚙", Rect2(1190, 9, 65, 42), _open_settings)

	# Left navigation
	_panel(self, Rect2(0, 70, 205, 590), Color("#211820"))
	_label(self, "MATE FIRE", Vector2(17, 78), Vector2(175, 42), 24, GOLD)
	var menu_items := ["PROFILE", "BATTLE STYLE", "COLLECTION", "VAULT",
		"BOOYAH PASS", "MISSIONS", "EVENTS", "STORE", "LUCK ROYALE"]
	for i in range(menu_items.size()):
		var item: String = menu_items[i]
		_button(self, item, Rect2(12, 132 + i * 54, 180, 45),
			_open_page.bind(item), item == current_page)

	# Center 3D character stage
	_panel(self, Rect2(215, 70, 525, 590), Color("#3b2b31"))
	_label(self, "YOUR CHARACTER", Vector2(235, 78), Vector2(300, 32), 17, GOLD)
	_create_3d_character()

	# Bottom action buttons
	_button(self, "EMOTES", Rect2(235, 595, 130, 42), _open_page.bind("EMOTES"))
	_button(self, "CHANGE OUTFIT", Rect2(375, 595, 170, 42), _open_page.bind("COLLECTION"))
	_button(self, "PLAY", Rect2(555, 590, 165, 52), _play, true)

	# Right profile panel
	_panel(self, Rect2(750, 70, 530, 590), Color("#211820"))
	_label(self, "PLAYER PROFILE", Vector2(770, 78), Vector2(280, 35), 22, GOLD)

	# Player avatar
	_panel(self, Rect2(775, 125, 105, 105), Color("#55304d"))
	_label(self, "MF", Vector2(795, 147), Vector2(65, 55), 34, WHITE)

	# Badge at avatar's top-right corner
	_panel(self, Rect2(855, 116, 42, 42), Color("#a87912"))
	_label(self, selected_badge, Vector2(860, 117), Vector2(32, 36), 24, GOLD)

	_label(self, nickname, Vector2(905, 125), Vector2(260, 38), 26, WHITE)
	_label(self, "UID: " + player_uid, Vector2(905, 164), Vector2(260, 25), 14, MUTED)
	_label(self, "LEVEL " + str(level), Vector2(905, 190), Vector2(120, 28), 18, GOLD)

	# Badge collection
	_label(self, "SPECIAL BADGES", Vector2(775, 250), Vector2(250, 30), 18, GOLD)
	var badge_names := ["V", "PRO", "C", "FF MOD"]
	var badge_colors := [
		Color("#ffc928"), Color("#ffc928"),
		Color("#36d9ed"), Color("#ff4545")
	]
	for i in range(4):
		var x := 775 + i * 123
		_panel(self, Rect2(x, 286, 112, 66), Color("#30232b"))
		_label(self, badge_names[i], Vector2(x + 5, 291), Vector2(102, 32), 21, badge_colors[i])
		_label(self, "BADGE", Vector2(x + 5, 322), Vector2(102, 22), 12, MUTED)

	# Level progress
	_label(self, "LEVEL PROGRESS", Vector2(775, 370), Vector2(200, 28), 17, GOLD)
	_label(self, str(xp) + " / " + str(xp_needed) + " XP",
		Vector2(1040, 370), Vector2(190, 28), 15, WHITE)

	var progress_bg := ColorRect.new()
	progress_bg.position = Vector2(775, 405)
	progress_bg.size = Vector2(470, 13)
	progress_bg.color = Color("#55464d")
	add_child(progress_bg)

	var progress_fill := ColorRect.new()
	progress_fill.position = Vector2(775, 405)
	progress_fill.size = Vector2(470.0 * float(xp) / float(xp_needed), 13)
	progress_fill.color = GOLD
	add_child(progress_fill)

	# Level rewards
	_label(self, "LEVEL REWARDS", Vector2(775, 432), Vector2(220, 30), 18, GOLD)
	for i in range(5):
		var x := 775 + i * 94
		_panel(self, Rect2(x, 468, 82, 75), Color("#392a32"))
		_label(self, ["OUTFIT", "GOLD", "EMOTE", "FRAME", "TICKET"][i],
			Vector2(x + 3, 485), Vector2(76, 35), 12, WHITE)

	# Emote and stats buttons
	_button(self, "EMOTE COLLECTION", Rect2(775, 565, 220, 48),
		_open_page.bind("EMOTES"))
	_button(self, "PLAYER STATS", Rect2(1010, 565, 235, 48),
		_open_page.bind("STATS"))

	status_label = _label(self, "Welcome to Mate Fire!", Vector2(220, 665),
		Vector2(800, 30), 14, MUTED)


func _create_3d_character() -> void:
	var holder := SubViewportContainer.new()
	holder.position = Vector2(220, 112)
	holder.size = Vector2(515, 465)
	holder.stretch = true
	holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(holder)

	var viewport := SubViewport.new()
	viewport.size = Vector2i(515, 465)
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

	var fill_light := OmniLight3D.new()
	fill_light.position = Vector3(2, 2, 2)
	fill_light.light_energy = 1.0
	world.add_child(fill_light)

	var body_mat := StandardMaterial3D.new()
	body_mat.albedo_color = Color("#202b45")
	var skin_mat := StandardMaterial3D.new()
	skin_mat.albedo_color = Color("#c98b65")
	var pants_mat := StandardMaterial3D.new()
	pants_mat.albedo_color = Color("#17151b")
	var hair_mat := StandardMaterial3D.new()
	hair_mat.albedo_color = Color("#e8e6ef")

	_add_capsule(world, Vector3(0, 1.45, 0), 0.38, 0.85, body_mat)
	_add_sphere(world, Vector3(0, 2.25, 0), 0.28, skin_mat)
	_add_sphere(world, Vector3(0, 2.43, -0.03), 0.29, hair_mat)
	_add_capsule(world, Vector3(-0.22, 0.55, 0), 0.14, 0.95, pants_mat)
	_add_capsule(world, Vector3(0.22, 0.55, 0), 0.14, 0.95, pants_mat)
	_add_capsule(world, Vector3(-0.48, 1.48, 0), 0.12, 0.72, skin_mat)
	_add_capsule(world, Vector3(0.48, 1.48, 0), 0.12, 0.72, skin_mat)


func _add_capsule(parent: Node3D, pos: Vector3, radius: float,
	height: float, material: Material) -> void:
	var mesh_instance := MeshInstance3D.new()
	var mesh := CapsuleMesh.new()
	mesh.radius = radius
	mesh.height = height
	mesh_instance.mesh = mesh
	mesh_instance.position = pos
	mesh_instance.material_override = material
	parent.add_child(mesh_instance)


func _add_sphere(parent: Node3D, pos: Vector3, radius: float,
	material: Material) -> void:
	var mesh_instance := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	mesh_instance.mesh = mesh
	mesh_instance.position = pos
	mesh_instance.material_override = material
	parent.add_child(mesh_instance)


func _open_page(page: String) -> void:
	current_page = page
	_build_lobby()
	if is_instance_valid(status_label):
		status_label.text = page + " screen selected. More features will be added here."


func _open_settings() -> void:
	_open_page("SETTINGS")


func _play() -> void:
	if is_instance_valid(status_label):
		status_label.text = "Practice mode is coming soon!"


func _open_settings_page() -> void:
	_open_page("SETTINGS")
