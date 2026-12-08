extends Control

var mission_list: VBoxContainer
var status_label: Label


func _ready() -> void:
	_build_screen()


func _build_screen() -> void:
	var background := ColorRect.new()
	background.color = Color("#171717")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 30)
	margin.add_theme_constant_override("margin_right", 30)
	margin.add_theme_constant_override("margin_top", 25)
	margin.add_theme_constant_override("margin_bottom", 25)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 12)
	margin.add_child(layout)

	var title := Label.new()
	title.text = "MISSIONS"
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	layout.add_child(title)

	status_label = Label.new()
	layout.add_child(status_label)

	mission_list = VBoxContainer.new()
	mission_list.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(mission_list)

	var back := Button.new()
	back.text = "BACK TO LOBBY"
	back.pressed.connect(func():
		get_tree().change_scene_to_file("res://scenes/main.tscn")
	)
	layout.add_child(back)

	_refresh_missions()


func _refresh_missions() -> void:
	for child in mission_list.get_children():
		child.queue_free()

	for mission in MateGame.missions.get_all_missions():
		var data: Dictionary = mission
		var panel := PanelContainer.new()
		mission_list.add_child(panel)

		var row := HBoxContainer.new()
		panel.add_child(row)

		var info := VBoxContainer.new()
		info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(info)

		var name_label := Label.new()
		name_label.text = str(data.get("name", "Mission"))
		info.add_child(name_label)

		var progress := Label.new()
		progress.text = "Progress: %s / %s" % [
			str(data.get("progress", 0)),
			str(data.get("target", 1))
		]
		info.add_child(progress)

		var claim := Button.new()
		claim.text = "CLAIMED" if bool(data.get("claimed", false)) else "CLAIM"
		claim.disabled = not bool(data.get("completed", false)) or bool(data.get("claimed", false))
		claim.pressed.connect(func():
			_claim_mission(str(data.get("id", "")))
		)
		row.add_child(claim)


func _claim_mission(mission_id: String) -> void:
	var claimed: bool = MateGame.missions.claim_reward(mission_id, MateGame.profile)
	status_label.text = "Reward claimed!" if claimed else "Mission is incomplete or already claimed."
	MateGame.save_game()
	_refresh_missions()
