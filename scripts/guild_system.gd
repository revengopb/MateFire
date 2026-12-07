extends RefCounted
class_name MateFireGuildSystem

const MAX_GUILD_LEVEL := 7

# Cumulative Glory requirements
const LEVEL_POINTS := [
	0,
	10000,
	40000,
	100000,
	180000,
	300000,
	500000
]

const MEMBER_CAPACITY := [
	20, 25, 30, 35, 40, 45, 50
]

static var guilds: Dictionary = {}
static var current_guild_id: String = ""


func create_guild(guild_name: String, tag: String, description: String) -> Dictionary:
	var clean_name := guild_name.strip_edges()
	var clean_tag := tag.strip_edges().to_upper()

	if clean_name.is_empty() or clean_tag.is_empty():
		return {"success": false, "message": "Name and tag required."}

	if clean_tag.length() > 5:
		return {"success": false, "message": "Tag maximum 5 characters."}

	if not current_guild_id.is_empty():
		return {"success": false, "message": "Leave current guild first."}

	var guild_id := str(randi_range(100000, 999999))

	while guilds.has(guild_id):
		guild_id = str(randi_range(100000, 999999))

	guilds[guild_id] = {
		"id": guild_id,
		"name": clean_name,
		"tag": clean_tag,
		"description": description.strip_edges(),
		"leader": "KIRAN",
		"members": ["KIRAN"],
		"level": 1,
		"xp": 0,
		"total_xp": 0,
		"points": 0
	}

	current_guild_id = guild_id

	return {
		"success": true,
		"message": "Guild created!",
		"guild": guilds[guild_id]
	}


func join_guild(guild_id: String, player_name: String = "KIRAN") -> Dictionary:
	if not current_guild_id.is_empty():
		return {"success": false, "message": "Leave current guild first."}

	if not guilds.has(guild_id):
		return {"success": false, "message": "Guild not found."}

	var guild: Dictionary = guilds[guild_id]
	var capacity := get_member_capacity(int(guild["level"]))

	if guild["members"].size() >= capacity:
		return {"success": false, "message": "Guild is full."}

	if not guild["members"].has(player_name):
		guild["members"].append(player_name)

	guilds[guild_id] = guild
	current_guild_id = guild_id

	return {
		"success": true,
		"message": "Joined guild!",
		"guild": guild
	}


func leave_guild(player_name: String = "KIRAN") -> Dictionary:
	if current_guild_id.is_empty() or not guilds.has(current_guild_id):
		return {"success": false, "message": "Not in a guild."}

	var guild: Dictionary = guilds[current_guild_id]

	if guild["leader"] == player_name and guild["members"].size() > 1:
		return {"success": false, "message": "Transfer leadership first."}

	guild["members"].erase(player_name)

	if guild["members"].is_empty():
		guilds.erase(current_guild_id)

	current_guild_id = ""

	return {"success": true, "message": "Left guild."}


func add_guild_xp(amount: int) -> Dictionary:
	if current_guild_id.is_empty() or not guilds.has(current_guild_id):
		return {"success": false, "message": "Not in a guild."}

	if amount <= 0:
		return {"success": false, "message": "Invalid points."}

	var guild: Dictionary = guilds[current_guild_id]
	var old_level := int(guild["level"])

	if old_level >= MAX_GUILD_LEVEL:
		return {"success": false, "message": "Maximum Guild Level 7 reached!"}

	guild["total_xp"] = int(guild["total_xp"]) + amount
	guild["points"] = int(guild["total_xp"])

	var new_level := old_level

	for i in range(LEVEL_POINTS.size()):
		if int(guild["total_xp"]) >= LEVEL_POINTS[i]:
			new_level = i + 1

	new_level = mini(new_level, MAX_GUILD_LEVEL)

	guild["level"] = new_level
	guild["xp"] = int(guild["total_xp"])

	guilds[current_guild_id] = guild

	return {
		"success": true,
		"message": "Guild leveled up!" if new_level > old_level else "Guild points added!",
		"level": new_level,
		"guild": guild
	}


func get_member_capacity(level: int) -> int:
	var index := clampi(level - 1, 0, MAX_GUILD_LEVEL - 1)
	return MEMBER_CAPACITY[index]


func get_level_progress() -> Dictionary:
	var guild := get_current_guild()

	if guild.is_empty():
		return {}

	var level := int(guild["level"])
	var total := int(guild["total_xp"])

	if level >= MAX_GUILD_LEVEL:
		return {
			"level": 7,
			"xp": total,
			"next_xp": 500000,
			"max_level": true
		}

	return {
		"level": level,
		"xp": total,
		"next_xp": LEVEL_POINTS[level],
		"max_level": false
	}


func get_current_guild() -> Dictionary:
	if current_guild_id.is_empty() or not guilds.has(current_guild_id):
		return {}

	return guilds[current_guild_id]


func get_all_guilds() -> Array:
	var result: Array = []

	for guild_id in guilds:
		result.append(guilds[guild_id])

	return result
