extends RefCounted
class_name MateFireStoreSystem

const ITEMS := {
	"gold_pack": {
		"name": "Gold Pack",
		"type": "gold",
		"price": 0,
		"amount": 1000
	},
	"diamond_pack": {
		"name": "Diamond Pack",
		"type": "diamonds",
		"price": 0,
		"amount": 100
	},
	"classic_outfit": {
		"name": "Classic Outfit",
		"type": "outfit",
		"price": 500,
		"amount": 1
	},
	"victory_emote": {
		"name": "Victory Emote",
		"type": "emote",
		"price": 300,
		"amount": 1
	},
	"profile_frame": {
		"name": "Profile Frame",
		"type": "frame",
		"price": 250,
		"amount": 1
	}
}


static func get_all_items() -> Dictionary:
	return ITEMS.duplicate(true)


static func get_item(item_id: String) -> Dictionary:
	if not ITEMS.has(item_id):
		return {}

	return ITEMS[item_id].duplicate(true)


static func purchase_item(
	item_id: String,
	profile: MateFireProfile
) -> bool:
	if not ITEMS.has(item_id):
		return false

	var item: Dictionary = ITEMS[item_id]
	var price := int(item["price"])

	if profile.gold < price:
		return false

	profile.gold -= price

	match str(item["type"]):
		"gold":
			profile.add_gold(int(item["amount"]))
		"diamonds":
			profile.add_diamonds(int(item["amount"]))
		"outfit":
			if not profile.unlocked_rewards.has(item["name"]):
				profile.unlocked_rewards.append(item["name"])
		"emote":
			profile.unlock_emote(item["name"])
		"frame":
			if not profile.unlocked_rewards.has(item["name"]):
				profile.unlocked_rewards.append(item["name"])

	MateFireSaveSystem.save_profile(profile)
	return true
