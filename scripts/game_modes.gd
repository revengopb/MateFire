extends RefCounted
class_name MateFireGameModes

const MODES := [
	"BR Ranked",
	"BR Classic",
	"CS Ranked",
	"Clash Squad",
	"Lone Wolf",
	"Team Deathmatch",
	"Training Ground",
	"Custom Room"
]

const MAPS := [
	"Bermuda",
	"Purgatory",
	"Kalahari",
	"Alpine",
	"NexTerra"
]

static func get_all_modes() -> Array:
	return MODES.duplicate()


static func get_all_maps() -> Array:
	return MAPS.duplicate()


static func is_ranked(mode: String) -> bool:
	return mode == "BR Ranked" or mode == "CS Ranked"


static func get_rank_type(mode: String) -> String:
	if mode == "BR Ranked":
		return "BR"
	if mode == "CS Ranked":
		return "CS"
	return "Unranked"


static func get_team_size(mode: String) -> int:
	match mode:
		"Lone Wolf":
			return 2
		"Clash Squad", "CS Ranked":
			return 8
		"Team Deathmatch":
			return 10
		"Training Ground":
			return 1
		_:
			return 48


static func get_mode_description(mode: String) -> String:
	match mode:
		"BR Ranked":
			return "Compete for BR rank points."
		"BR Classic":
			return "Classic battle royale experience."
		"CS Ranked":
			return "Fight for CS rank points."
		"Clash Squad":
			return "Team versus team round battles."
		"Lone Wolf":
			return "One versus one challenge."
		"Team Deathmatch":
			return "Fast team combat."
		"Training Ground":
			return "Practice your skills."
		"Custom Room":
			return "Create a private match with friends."
		_:
			return "Select a game mode."
