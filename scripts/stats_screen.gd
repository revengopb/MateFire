extends Control

var title_label: Label
var stats_container: VBoxContainer


func _ready() -> void:
	_build_screen()


func _build_screen() -> void:
	var background := ColorRect.new()
	background.color = Color("#171717")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 35)
	margin.add_theme_constant_override("margin_right", 35)
	margin.add_theme_constant_override("margin_top", 25)
	margin.add_theme_constant_override("margin_bottom", 25)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 18)
	margin.add_child(layout)

	var header := HBoxContainer.new()
	layout.add_child(header)

	title_label = Label.new()
	title_label.text = "PLAYER STATISTICS"
	title_label.add_theme_font_size_override("font_size", 30)
	title_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title_label)

	var back_button := Button.new()
	back_button.text = "BACK"
	back_button.pressed.connect(_go_back)
	header.add_child(back_button)

	var nickname := Label.new()
	nickname.text = MateGame.profile.nickname
	nickname.add_theme_font_size_override("font_size", 24)
	layout.add_child(nickname)

	var divider := HSeparator.new()
	layout.add_child(divider)

	stats_container = VBoxContainer.new()
	stats_container.add_theme_constant_override("separation", 12)
	layout.add_child(stats_container)

	_refresh_stats()


func _refresh_stats() -> void:
	for child in stats_container.get_children():
		child.queue_free()

	var data: Dictionary = MateGame.stats.get_stats()

	_add_stat("MATCHES PLAYED", str(data["matches_played"]))
	_add_stat("MATCHES WON", str(data["matches_won"]))
	_add_stat("BOOYAH", str(data["booyahs"]))
	_add_stat("TOTAL KILLS", str(data["kills"]))
	_add_stat("TOTAL DEATHS", str(data["deaths"]))
	_add_stat("K/D RATIO", "%.2f" % data["kd_ratio"])
	_add_stat("HEADSHOTS", str(data["headshots"]))
	_add_stat("HEADSHOT RATE", "%.1f%%" % data["headshot_rate"])
	_add_stat("WIN RATE", "%.1f%%" % data["win_rate"])
	_add_stat("DAMAGE DEALT", str(data["damage_dealt"]))
	_add_stat("CS WINS", str(data["cs_wins"]))
	_add_stat("CS LOSSES", str(data["cs_losses"]))


func _add_stat(stat_name: String, stat_value: String) -> void:
	var row := HBoxContainer.new()
	stats_container.add_child(row)

	var name_label := Label.new()
	name_label.text = stat_name
	name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(name_label)

	var value_label := Label.new()
	value_label.text = stat_value
	value_label.add_theme_color_override(
		"font_color",
		Color("#ffb52e")
	)
	row.add_child(value_label)


func _go_back() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
