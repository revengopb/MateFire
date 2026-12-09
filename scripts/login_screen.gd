
extends Control

const BG := Color("#171019")
const GOLD := Color("#ffc928")
const WHITE := Color("#fff4df")

var progress := 0.0
var progress_bar: ProgressBar
var progress_label: Label


func _ready() -> void:
	_build_screen()


func _build_screen() -> void:
	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var title := Label.new()
	title.text = "MATE FIRE"
	title.position = Vector2(0, 190)
	title.size = Vector2(1280, 70)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 52)
	title.add_theme_color_override("font_color", GOLD)
	add_child(title)

	var subtitle := Label.new()
	subtitle.text = "BATTLE ROYALE"
	subtitle.position = Vector2(0, 270)
	subtitle.size = Vector2(1280, 40)
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 20)
	subtitle.add_theme_color_override("font_color", WHITE)
	add_child(subtitle)

	progress_bar = ProgressBar.new()
	progress_bar.position = Vector2(340, 540)
	progress_bar.size = Vector2(600, 18)
	progress_bar.max_value = 100
	progress_bar.value = 0
	progress_bar.show_percentage = false
	add_child(progress_bar)

	progress_label = Label.new()
	progress_label.position = Vector2(340, 565)
	progress_label.size = Vector2(600, 35)
	progress_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	progress_label.text = "LOADING 0%"
	progress_label.add_theme_font_size_override("font_size", 16)
	progress_label.add_theme_color_override("font_color", GOLD)
	add_child(progress_label)

	var timer := Timer.new()
	timer.wait_time = 0.04
	timer.timeout.connect(_advance_loading)
	add_child(timer)
	timer.start()


func _advance_loading() -> void:
	progress = minf(progress + randf_range(1.0, 3.0), 100.0)
	progress_bar.value = progress
	progress_label.text = "LOADING " + str(int(progress)) + "%"

	if progress >= 100.0:
		var login := MateFireLoginSystem.new()

		if login.load_login():
			get_tree().change_scene_to_file("res://scenes/main.tscn")
		else:
			get_tree().change_scene_to_file("res://scenes/login_screen.tscn")
