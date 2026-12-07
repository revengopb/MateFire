extends RefCounted
class_name MateFireMissionSystem

const MISSIONS := {
	"play_1": {
		"name": "First Battle",
		"description": "Play 1 match.",
		"target": 1,
		"reward_gold": 100
	},
	"play_5": {
		"name": "Battle Rookie",
		"description": "Play 5 matches.",
		"target": 5,
		"reward_gold": 300
	},
	"play_10": {
		"name": "Battle Veteran",
		"description": "Play 10 matches.",
		"target": 10,
		"reward_gold": 500
	},
	"earn_xp": {
		"name": "XP Hunter",
		"description": "Earn 500 XP.",
		"target": 500,
		"reward_gold": 250
	},
	"play_ranked": {
		"name": "Rank Challenger",
		"description": "Play 3 ranked matches.",
		"target": 3,
		"reward_gold": 400
	}
}

var progress: Dictionary = {}
var claimed: Array[String] = []


func _init() -> void:
	for mission_id in MISSIONS:
		progress[mission_id] = 0


func add_progress(mission_id: String, amount: int = 1) -> void:
	if not MISSIONS.has(mission_id):
		return

	if claimed.has(mission_id):
		return

	progress[mission_id] = mini(
		int(progress[mission_id]) + maxi(0, amount),
		int(MISSIONS[mission_id]["target"])
	)


func is_completed(mission_id: String) -> bool:
	if not MISSIONS.has(mission_id):
		return false

	return int(progress[mission_id]) >= int(
		MISSIONS[mission_id]["target"]
	)


func claim_reward(
	mission_id: String,
	profile: MateFireProfile
) -> bool:
	if not is_completed(mission_id):
		return false

	if claimed.has(mission_id):
		return false

	profile.add_gold(
		int(MISSIONS[mission_id]["reward_gold"])
	)

	claimed.append(mission_id)
	return true


func get_mission_info(mission_id: String) -> Dictionary:
	if not MISSIONS.has(mission_id):
		return {}

	var result: Dictionary = MISSIONS[mission_id].duplicate(true)
	result["progress"] = int(progress[mission_id])
	result["completed"] = is_completed(mission_id)
	result["claimed"] = claimed.has(mission_id)

	return result


func get_all_missions() -> Array[Dictionary]:
	var result: Array[Dictionary] = []

	for mission_id in MISSIONS:
		result.append(get_mission_info(mission_id))

	return result
