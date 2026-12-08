extends Control

var item_list: VBoxContainer
var details: VBoxContainer
var selected_item: Dictionary = {}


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
	layout.add_theme_constant_override("separation", 15)
	margin.add_child(layout)

	var header := HBoxContainer.new()
	layout.add_child(header)

	var title := Label.new()
	title.text = "MATE FIRE STORE"
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color("#ffb52e"))
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)

	var balance := Label.new()
	balance.text = "Gold: %d   Diamonds: %d" % [
		MateGame.profile.gold,
		MateGame.profile.diamonds
	]
	header.add_child(balance)

	var back := Button.new()
	back.text = "BACK"
	back.pressed.connect(_go_back)
	header.add_child(back)

	var columns := HBoxContainer.new()
	columns.add_theme_constant_override("separation", 20)
	columns.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(columns)

	item_list = VBoxContainer.new()
	item_list.custom_minimum_size.x = 280
	item_list.add_theme_constant_override("separation", 8)
	columns.add_child(item_list)

	var panel := PanelContainer.new()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	columns.add_child(panel)

	details = VBoxContainer.new()
	details.add_theme_constant_override("separation", 12)
	panel.add_child(details)

	_build_items()


func _build_items() -> void:
	for child in item_list.get_children():
		child.queue_free()

	for item_id in MateFireStoreSystem.get_all_items():
		var item_data: Dictionary = MateFireStoreSystem.get_item(str(item_id))
		var button := Button.new()
		button.text = str(item_data.get("name", "Item"))
		button.custom_minimum_size.y = 48
		button.pressed.connect(func():
			_show_item(item_data)
		)
		item_list.add_child(button)


func _show_item(item: Dictionary) -> void:
	selected_item = item

	for child in details.get_children():
		child.queue_free()

	var heading := Label.new()
	heading.text = str(item.get("name", "Item"))
	heading.add_theme_font_size_override("font_size", 27)
	heading.add_theme_color_override("font_color", Color("#ffb52e"))
	details.add_child(heading)

	_add_detail("Category", str(item.get("type", "Item")))
	_add_detail("Price", str(item.get("price", 0)) + " Gold")

	var description := Label.new()
	description.text = str(item.get("description", "Mate Fire store item."))
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	details.add_child(description)

	var purchase := Button.new()
	purchase.text = "PURCHASE"
	purchase.custom_minimum_size.y = 46
	purchase.pressed.connect(_purchase_selected)
	details.add_child(purchase)


func _add_detail(label_text: String, value: String) -> void:
	var row := HBoxContainer.new()
	details.add_child(row)

	var label := Label.new()
	label.text = label_text
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(label)

	var result := Label.new()
	result.text = value
	result.add_theme_color_override("font_color", Color("#ffb52e"))
	row.add_child(result)


func _purchase_selected() -> void:
	if selected_item.is_empty():
		return

	var item_id := str(selected_item.get("id", ""))

	if item_id.is_empty():
		for key in MateFireStoreSystem.get_all_items():
			var item_data: Dictionary = MateFireStoreSystem.get_item(str(key))
			if str(item_data.get("name", "")) == str(selected_item.get("name", "")):
				item_id = str(key)
				break

	var purchased: bool = MateFireStoreSystem.purchase_item(item_id, MateGame.profile)
	MateGame.save_game()

	for child in details.get_children():
		child.queue_free()

	var message := Label.new()
	message.text = "Purchase successful!" if purchased else "Purchase failed: not enough gold or invalid item."
	message.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	details.add_child(message)

	_add_button("BACK TO STORE", _build_items)


func _add_button(label_text: String, action: Callable) -> void:
	var button := Button.new()
	button.text = label_text
	button.custom_minimum_size.y = 42
	button.pressed.connect(action)
	details.add_child(button)


func _go_back() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
