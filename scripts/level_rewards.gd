extends RefCounted
class_name MateFireLevelRewards

const REWARDS := {
	5: {
		"name": "Gold Pack",
		"type": "gold",
		"amount": 1000
	},
	10: {
		"name": "Classic Outfit",
		"type": "outfit",
		"amount": 1
	},
	15: {
		"name": "Victory Emote",
		"type": "emote",
		"amount": 1
	},
	20: {
		"name": "Profile Frame",
		"type": "frame",
		"amount": 1
	},
	25: {
		"name": "Diamond Pack",
		"type": "diamonds",
		"amount": 100
	},
	30: {
		"name": "Special Outfit",
		"type": "outfit",
		"amount": 1
	},
	40: {
		"name": "Rare Emote",
		"type": "emote",
		"amount": 1
	},
	50: {
		"name": "Legend Frame",
		"type": "frame",
		"amount": 1
	}
}


static func get_all_rewards() -> Dictionary:
	return REWARDS.duplicate(true)


static func get_reward_for_level(level: int) -> Dictionary:
	if not REWARDS.has(level):
		return {}

	return REWARDS[level].duplicate(true)


static func has_reward(level: int) -> bool:
	return REWARDS.has(level)


static func get_next_reward_level(current_level: int) -> int:
	var levels: Array = REWARDS.keys()
	levels.sort()

	for reward_level in levels:
		if int(reward_level) > current_level:
			return int(reward_level)

	return -1


static func get_levels_until_reward(current_level: int) -> int:
	var next_level := get_next_reward_level(current_level)

	if next_level == -1:
		return 0

	return next_level - current_level
