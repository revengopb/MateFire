extends Node

var profile: MateFireProfile
var settings: MateFireSettingsSystem
var friends: MateFireFriendsSystem
var inventory: MateFireInventorySystem
var missions: MateFireMissionSystem
var events: MateFireEventSystem
var booyah_pass: MateFireBooyahPassSystem
var craftland: MateFireCraftlandSystem
var stats: MateFireStatsSystem
var characters: MateFireCharacterSystem

var selected_mode := "BR Ranked"
var selected_map := "Bermuda"
var custom_room: MateFireCustomRoom


func _ready() -> void:
	profile = MateFireProfile.new()
	MateFireSaveSystem.load_profile(profile)

	settings = MateFireSettingsSystem.new()
	settings.load_settings()

	friends = MateFireFriendsSystem.new()
	inventory = MateFireInventorySystem.new()
	missions = MateFireMissionSystem.new()
	events = MateFireEventSystem.new()
	booyah_pass = MateFireBooyahPassSystem.new()
	craftland = MateFireCraftlandSystem.new()
	stats = MateFireStatsSystem.new()
	characters = MateFireCharacterSystem.new()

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
	if amount <= 0:
		return

	profile.add_xp(amount)
	booyah_pass.add_pass_xp(amount)
	missions.add_progress("earn_xp", amount)
	events.add_progress("champion", amount)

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


func record_match(
	match_kills: int = 0,
	match_deaths: int = 0,
	match_headshots: int = 0,
	match_damage: int = 0,
	survival_time: int = 0,
	won: bool = false
) -> void:
	var is_cs := (
		selected_mode == "CS Ranked"
		or selected_mode == "Clash Squad"
	)

	stats.record_match(
		match_kills,
		match_deaths,
		match_headshots,
		match_damage,
		survival_time,
		won,
		is_cs
	)

	missions.add_progress("play_1")
	missions.add_progress("play_5")
	missions.add_progress("play_10")
	events.add_progress("welcome")
	events.add_progress("weekend")

	if selected_mode == "BR Ranked" or selected_mode == "CS Ranked":
		missions.add_progress("play_ranked")

	save_game()


func get_current_rank() -> String:
	if selected_mode == "BR Ranked":
		return MateFireRankSystem.get_rank(profile.br_rank_points)

	if selected_mode == "CS Ranked":
		return MateFireRankSystem.get_rank(profile.cs_rank_points)

	return "Unranked"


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


func save_game() -> bool:
	var profile_saved := MateFireSaveSystem.save_profile(profile)
	var settings_saved := settings.save_settings()
	return profile_saved and settings_saved
