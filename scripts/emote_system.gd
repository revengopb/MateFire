extends RefCounted
class_name MateFireEmoteSystem

const EMOTES := {
	"Wave": {"level": 1, "free": true},
	"Clap": {"level": 2, "free": true},
	"Dance": {"level": 5, "free": true},
	"Booyah": {"level": 10, "free": true},
	"LOL": {"level": 15, "free": true},
	"Salute": {"level": 20, "free": true},
	"Victory": {"level": 25, "free": true},
	"Flex": {"level": 30, "free": true},
	"Champion": {"level": 40, "free": true},
	"Legend": {"level": 50, "free": true}
}


static func get_all_emotes() -> Array:
	return EMOTES.keys()


static func is_unlocked(emote_name: String, player_level: int) -> bool:
	if not EMOTES.has(emote_name):
		return false

	return player_level >= int(EMOTES[emote_name]["level"])


static func get_required_level(emote_name: String) -> int:
	if not EMOTES.has(emote_name):
		return -1

	return int(EMOTES[emote_name]["level"])


static func get_unlocked_emotes(player_level: int) -> Array[String]:
	var result: Array[String] = []

	for emote_name in EMOTES:
		if is_unlocked(emote_name, player_level):
			result.append(emote_name)

	return result


static func get_locked_emotes(player_level: int) -> Array[String]:
	var result: Array[String] = []

	for emote_name in EMOTES:
		if not is_unlocked(emote_name, player_level):
			result.append(emote_name)

	return result
