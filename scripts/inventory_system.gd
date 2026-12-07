extends RefCounted
class_name MateFireInventorySystem

var items: Dictionary = {}
var equipped_outfit := ""
var equipped_frame := ""
var equipped_emote := "Wave"


func add_item(item_id: String, amount: int = 1) -> bool:
	if item_id.strip_edges().is_empty() or amount <= 0:
		return false

	items[item_id] = int(items.get(item_id, 0)) + amount
	return true


func remove_item(item_id: String, amount: int = 1) -> bool:
	if amount <= 0 or not items.has(item_id):
		return false

	if int(items[item_id]) < amount:
		return false

	items[item_id] = int(items[item_id]) - amount

	if int(items[item_id]) <= 0:
		items.erase(item_id)

	return true


func has_item(item_id: String) -> bool:
	return int(items.get(item_id, 0)) > 0


func get_item_count(item_id: String) -> int:
	return int(items.get(item_id, 0))


func equip_outfit(item_id: String) -> bool:
	if not has_item(item_id):
		return false

	equipped_outfit = item_id
	return true


func equip_frame(item_id: String) -> bool:
	if not has_item(item_id):
		return false

	equipped_frame = item_id
	return true


func equip_emote(emote_name: String) -> bool:
	if not MateFireEmoteSystem.get_all_emotes().has(emote_name):
		return false

	equipped_emote = emote_name
	return true


func get_inventory() -> Dictionary:
	return items.duplicate(true)


func get_equipped_items() -> Dictionary:
	return {
		"outfit": equipped_outfit,
		"frame": equipped_frame,
		"emote": equipped_emote
	}
