class_name MateFireCharacterSystem
extends RefCounted

const CHARACTERS := [
	{
		"id": "kairo",
		"name": "Kairo",
		"role": "Balanced Fighter",
		"description": "A skilled survivor ready for battle.",
		"price": 0,
		"unlocked": true
	},
	{
		"id": "ryden",
		"name": "Ryden",
		"role": "Assault Specialist",
		"description": "A fearless fighter with a bold attitude.",
		"price": 2500,
		"unlocked": false
	},
	{
		"id": "nex",
		"name": "Nex",
		"role": "Scout",
		"description": "A quick and clever battlefield explorer.",
		"price": 3000,
		"unlocked": false
	},
	{
		"id": "zara",
		"name": "Zara",
		"role": "Tactical Specialist",
		"description": "A focused survivor with tactical skills.",
		"price": 3500,
		"unlocked": false
	},
	{
		"id": "vega",
		"name": "Vega",
		"role": "Defender",
		"description": "A dependable fighter who stands strong.",
		"price": 4000,
		"unlocked": false
	}
]

var unlocked_characters: Array[String] = ["kairo"]
var selected_character := "kairo"


func get_all_characters() -> Array:
	var result: Array = []

	for character in CHARACTERS:
		var item: Dictionary = character.duplicate(true)
		item["unlocked"] = unlocked_characters.has(item["id"])
		result.append(item)

	return result


func get_character(character_id: String) -> Dictionary:
	for character in CHARACTERS:
		if character["id"] == character_id:
			var result: Dictionary = character.duplicate(true)
			result["unlocked"] = unlocked_characters.has(character_id)
			return result

	return {}


func unlock_character(character_id: String, gold: int) -> Dictionary:
	var character := get_character(character_id)

	if character.is_empty():
		return {"success": false, "message": "Character not found."}

	if unlocked_characters.has(character_id):
		return {"success": false, "message": "Already unlocked."}

	var price := int(character["price"])

	if gold < price:
		return {"success": false, "message": "Not enough gold."}

	unlocked_characters.append(character_id)

	return {
		"success": true,
		"gold_spent": price,
		"message": "Character unlocked."
	}


func select_character(character_id: String) -> bool:
	if not unlocked_characters.has(character_id):
		return false

	selected_character = character_id
	return true


func get_selected_character() -> Dictionary:
	return get_character(selected_character)


func get_save_data() -> Dictionary:
	return {
		"unlocked_characters": unlocked_characters,
		"selected_character": selected_character
	}


func load_save_data(data: Dictionary) -> void:
	unlocked_characters.clear()

	for character_id in data.get("unlocked_characters", ["kairo"]):
		var character := get_character(str(character_id))

		if not character.is_empty():
			unlocked_characters.append(str(character_id))

	if not unlocked_characters.has("kairo"):
		unlocked_characters.append("kairo")

	var saved_selection := str(data.get("selected_character", "kairo"))

	if unlocked_characters.has(saved_selection):
		selected_character = saved_selection
	else:
		selected_character = "kairo"
