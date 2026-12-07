extends RefCounted
class_name MateFireGuildSystem

# Local prototype storage. Online guilds require a server/backend.
static var guilds: Dictionary = {}
static var current_guild_id: String = ""

func create_guild(guild_name: String, tag: String, description: String) -> Dictionary:
	var clean_name := guild_name.strip_edges()
	var clean_tag := tag.strip_edges().to_upper()
	if clean_name.is_empty() or clean_tag.is_empty():
		return {"success": false, "message": "Guild name and tag are required."}
	if clean_tag.length() > 5:
		return {"success": false, "message": "Guild tag must be 5 characters or fewer."}
	if not current_guild_id.is_empty():
		return {"success": false, "message": "Leave your current guild first."}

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
		"points": 0
	}
	current_guild_id = guild_id
	return {"success": true, "message": "Guild created!", "guild": guilds[guild_id]}

func join_guild(guild_id: String, player_name: String = "KIRAN") -> Dictionary:
	if not current_guild_id.is_empty():
		return {"success": false, "message": "Leave your current guild first."}
	if not guilds.has(guild_id):
		return {"success": false, "message": "Guild code not found."}
	var guild: Dictionary = guilds[guild_id]
	if not guild["members"].has(player_name):
		guild["members"].append(player_name)
	guilds[guild_id] = guild
	current_guild_id = guild_id
	return {"success": true, "message": "Joined guild!", "guild": guild}

func leave_guild(player_name: String = "KIRAN") -> Dictionary:
	if current_guild_id.is_empty() or not guilds.has(current_guild_id):
		return {"success": false, "message": "You are not in a guild."}
	var guild: Dictionary = guilds[current_guild_id]
	if guild["leader"] == player_name and guild["members"].size() > 1:
		return {"success": false, "message": "Transfer leadership before leaving."}
	guild["members"].erase(player_name)
	if guild["members"].is_empty():
		guilds.erase(current_guild_id)
	current_guild_id = ""
	return {"success": true, "message": "You left the guild."}

func get_current_guild() -> Dictionary:
	if current_guild_id.is_empty() or not guilds.has(current_guild_id):
		return {}
	return guilds[current_guild_id]

func get_all_guilds() -> Array:
	var result: Array = []
	for guild_id in guilds:
		result.append(guilds[guild_id])
	return result
