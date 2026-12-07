extends RefCounted
class_name MateFireProfile

var nickname := "KIRAN"
var player_uid := "MF-1000001"
var level := 1
var xp := 0
var gold := 12500
var diamonds := 500

var br_rank_points := 0
var cs_rank_points := 0

var badges := {
	"V": false,
	"PRO": false,
	"C": false,
	"FF MOD": false
}

var unlocked_emotes: Array[String] = ["Wave"]
var unlocked_rewards: Array[String] = []

const XP_PER_LEVEL := 1000

const LEVEL_REWARDS := {
	5: "Gold Pack",
	10: "Classic Outfit",
	15: "Victory Emote",
	20: "Profile Frame",
	25: "Diamond Pack",
	30: "Special Outfit",
	40: "Rare Emote",
	50: "Legend Frame"
}


func set_nickname(new_name: String) -> bool:
	new_name = new_name.strip_edges()

	if new_name.length() < 3 or new_name.length() > 16:
		return false

	if not new_name.is_valid_identifier():
		return false

	nickname = new_name.to_upper()
	return true


func add_xp(amount: int) -> void:
	if amount <= 0:
		return

	xp += amount

	while xp >= XP_PER_LEVEL:
		xp -= XP_PER_LEVEL
		level += 1

		if LEVEL_REWARDS.has(level):
			unlocked_rewards.append(LEVEL_REWARDS[level])


func unlock_emote(emote_name: String) -> void:
	if not unlocked_emotes.has(emote_name):
		unlocked_emotes.append(emote_name)


func set_badge(badge_name: String, enabled: bool) -> bool:
	if not badges.has(badge_name):
		return false

	badges[badge_name] = enabled
	return true


func get_active_badges() -> Array[String]:
	var result: Array[String] = []

	for badge_name in badges:
		if badges[badge_name]:
			result.append(badge_name)

	return result


func add_gold(amount: int) -> void:
	gold = maxi(0, gold + amount)


func add_diamonds(amount: int) -> void:
	diamonds = maxi(0, diamonds + amount)


func get_profile_data() -> Dictionary:
	return {
		"nickname": nickname,
		"uid": player_uid,
		"level": level,
		"xp": xp,
		"gold": gold,
		"diamonds": diamonds,
		"br_rank_points": br_rank_points,
		"cs_rank_points": cs_rank_points,
		"badges": get_active_badges(),
		"emotes": unlocked_emotes,
		"rewards": unlocked_rewards
	}
