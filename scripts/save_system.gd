extends RefCounted
class_name MateFireSaveSystem

const SAVE_PATH := "user://mate_fire_profile.json"


static func save_profile(profile: MateFireProfile) -> bool:
	var data: Dictionary = profile.get_profile_data()
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)

	if file == null:
		push_error("Mate Fire: Could not save profile.")
		return false

	file.store_string(JSON.stringify(data, "\t"))
	file.close()
	return true


static func load_profile(profile: MateFireProfile) -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return false

	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)

	if file == null:
		return false

	var content := file.get_as_text()
	file.close()

	var json := JSON.new()
	var error := json.parse(content)

	if error != OK:
		push_error("Mate Fire: Save file is invalid.")
		return false

	if not json.data is Dictionary:
		return false

	var data: Dictionary = json.data

	profile.nickname = str(data.get("nickname", "KIRAN"))
	profile.player_uid = str(data.get("uid", "MF-1000001"))
	profile.level = int(data.get("level", 1))
	profile.xp = int(data.get("xp", 0))
	profile.gold = int(data.get("gold", 12500))
	profile.diamonds = int(data.get("diamonds", 500))

	profile.br_rank_points = int(data.get("br_rank_points", 0))
	profile.cs_rank_points = int(data.get("cs_rank_points", 0))

	var saved_badges: Array = data.get("badges", [])
	for badge_name in profile.badges.keys():
		profile.badges[badge_name] = saved_badges.has(badge_name)

	profile.unlocked_emotes.clear()
	for emote in data.get("emotes", ["Wave"]):
		profile.unlocked_emotes.append(str(emote))

	profile.unlocked_rewards.clear()
	for reward in data.get("rewards", []):
		profile.unlocked_rewards.append(str(reward))

	return true


static func delete_save() -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return true

	return DirAccess.remove_absolute(
		ProjectSettings.globalize_path(SAVE_PATH)
	) == OK
