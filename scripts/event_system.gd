extends RefCounted
class_name MateFireEventSystem

const EVENTS := {
	"welcome": {
		"name": "Welcome Event",
		"description": "Complete your first battles.",
		"target": 3,
		"reward": "500 Gold",
		"reward_gold": 500
	},
	"weekend": {
		"name": "Weekend Warrior",
		"description": "Play 5 matches.",
		"target": 5,
		"reward": "1000 Gold",
		"reward_gold": 1000
	},
	"champion": {
		"name": "Road to Champion",
		"description": "Earn 1000 XP.",
		"target": 1000,
		"reward": "100 Diamonds",
		"reward_diamonds": 100
	}
}

var progress: Dictionary = {}
var claimed: Array[String] = []


func _init() -> void:
	for event_id in EVENTS:
		progress[event_id] = 0


func add_progress(event_id: String, amount: int = 1) -> void:
	if not EVENTS.has(event_id):
		return

	if claimed.has(event_id):
		return

	progress[event_id] = mini(
		int(progress[event_id]) + maxi(0, amount),
		int(EVENTS[event_id]["target"])
	)


func is_completed(event_id: String) -> bool:
	if not EVENTS.has(event_id):
		return false

	return int(progress[event_id]) >= int(
		EVENTS[event_id]["target"]
	)


func claim_reward(
	event_id: String,
	profile: MateFireProfile
) -> bool:
	if not is_completed(event_id):
		return false

	if claimed.has(event_id):
		return false

	var event: Dictionary = EVENTS[event_id]

	profile.add_gold(int(event.get("reward_gold", 0)))
	profile.add_diamonds(int(event.get("reward_diamonds", 0)))

	claimed.append(event_id)
	MateFireSaveSystem.save_profile(profile)

	return true


func get_event_info(event_id: String) -> Dictionary:
	if not EVENTS.has(event_id):
		return {}

	var result: Dictionary = EVENTS[event_id].duplicate(true)
	result["progress"] = int(progress[event_id])
	result["completed"] = is_completed(event_id)
	result["claimed"] = claimed.has(event_id)

	return result


func get_all_events() -> Array[Dictionary]:
	var result: Array[Dictionary] = []

	for event_id in EVENTS:
		result.append(get_event_info(event_id))

	return result
