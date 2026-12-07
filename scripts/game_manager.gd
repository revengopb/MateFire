extends Node

var profile: MateFireProfile
var selected_mode := "BR Ranked"
var selected_map := "Bermuda"
var custom_room: MateFireCustomRoom


func _ready() -> void:
	profile = MateFireProfile.new()
	MateFireSaveSystem.load_profile(profile)
	custom_room = MateFireCustomRoom.new()


func select_mode(mode: String) -> bool:
	if not MateFireGameModes.get_all_modes().has(mode):
		return false

	selected_mode = mode
	return true


func select_map(map: String) -> bool:
	if not MateFireGameModes.get_all_maps().has(map):
		return false

	selected_map = map
	return true


func add_match_xp(amount: int) -> void:
	profile.add_xp(amount)
	save_game()


func add_rank_points(amount: int) -> void:
	if selected_mode == "BR Ranked":
		profile.br_rank_points = maxi(
			0, profile.br_rank_points + amount
		)
	elif selected_mode == "CS Ranked":
		profile.cs_rank_points = maxi(
			0, profile.cs_rank_points + amount
		)

	save_game()


func get_current_rank() -> String:
	if selected_mode == "BR Ranked":
		return MateFireRankSystem.get_rank(profile.br_rank_points)

	if selected_mode == "CS Ranked":
		return MateFireRankSystem.get_rank(profile.cs_rank_points)

	return "Unranked"


func save_game() -> bool:
	return MateFireSaveSystem.save_profile(profile)


func create_custom_room(
	room_name: String,
	private_room: bool = false,
	password: String = ""
) -> void:
	custom_room.create_room(
		room_name,
		selected_map,
		"Squad",
		private_room,
		password
	)
