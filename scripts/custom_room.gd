extends RefCounted
class_name MateFireCustomRoom

var room_name := "Mate Fire Room"
var room_code := ""
var password := ""
var map_name := "Bermuda"
var team_mode := "Squad"
var max_players := 48
var current_players := 1
var is_private := false
var match_started := false

func create_room(
	name: String,
	map: String,
	mode: String,
	private_room: bool = false,
	room_password: String = ""
) -> void:
	room_name = name
	map_name = map
	team_mode = mode
	is_private = private_room
	password = room_password
	room_code = str(randi_range(100000, 999999))
	current_players = 1
	match_started = false


func join_room(code: String, entered_password: String = "") -> bool:
	if code != room_code:
		return false
	if is_private and entered_password != password:
		return false
	if match_started or current_players >= max_players:
		return false

	current_players += 1
	return true


func leave_room() -> void:
	current_players = maxi(0, current_players - 1)


func start_match() -> bool:
	if current_players < 1 or match_started:
		return false

	match_started = true
	return true


func get_room_info() -> Dictionary:
	return {
		"name": room_name,
		"code": room_code,
		"map": map_name,
		"mode": team_mode,
		"players": current_players,
		"max_players": max_players,
		"private": is_private,
		"started": match_started
	}
