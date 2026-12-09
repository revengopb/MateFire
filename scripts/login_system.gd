extends RefCounted
class_name MateFireLoginSystem

const SAVE_PATH := "user://mate_fire_login.json"

var is_logged_in := false
var login_method := ""
var player_name := ""


func guest_login(nickname: String = "PLAYER") -> bool:
	nickname = nickname.strip_edges()

	if nickname.is_empty():
		nickname = "PLAYER"

	if nickname.length() > 16:
		nickname = nickname.substr(0, 16)

	player_name = nickname
	login_method = "Guest"
	is_logged_in = true

	return _save_login()


func google_login() -> bool:
	return _demo_login("Google")


func facebook_login() -> bool:
	return _demo_login("Facebook")


func apple_login() -> bool:
	return _demo_login("Apple")


func _demo_login(method: String) -> bool:
	login_method = method
	is_logged_in = false
	return false


func logout() -> void:
	is_logged_in = false
	login_method = ""
	player_name = ""

	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(
			ProjectSettings.globalize_path(SAVE_PATH)
		)


func _save_login() -> bool:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)

	if file == null:
		push_error("Mate Fire: Could not save login.")
		return false

	var data := {
		"logged_in": is_logged_in,
		"method": login_method,
		"player_name": player_name
	}

	file.store_string(JSON.stringify(data))
	file.close()

	return true


func load_login() -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return false

	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)

	if file == null:
		return false

	var json := JSON.new()
	var error := json.parse(file.get_as_text())
	file.close()

	if error != OK or not json.data is Dictionary:
		return false

	var data: Dictionary = json.data

	is_logged_in = bool(data.get("logged_in", false))
	login_method = str(data.get("method", ""))
	player_name = str(data.get("player_name", ""))

	if not is_logged_in or player_name.is_empty():
		is_logged_in = false
		login_method = ""
		player_name = ""
		return false

	return true
