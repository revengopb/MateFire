extends RefCounted
class_name MateFireSettingsSystem

const SAVE_PATH := "user://mate_fire_settings.json"

var music_enabled := true
var sound_enabled := true
var vibration_enabled := true
var fps_limit := 60
var graphics_quality := "Medium"
var language := "English"


func set_music(enabled: bool) -> void:
	music_enabled = enabled
	save_settings()


func set_sound(enabled: bool) -> void:
	sound_enabled = enabled
	save_settings()


func set_vibration(enabled: bool) -> void:
	vibration_enabled = enabled
	save_settings()


func set_fps_limit(value: int) -> void:
	if value not in [30, 60, 90, 120]:
		return

	fps_limit = value
	Engine.max_fps = value
	save_settings()


func set_graphics_quality(value: String) -> void:
	if value not in ["Low", "Medium", "High"]:
		return

	graphics_quality = value
	save_settings()


func set_language(value: String) -> void:
	if value not in ["English", "Hindi"]:
		return

	language = value
	save_settings()


func save_settings() -> bool:
	var data := {
		"music": music_enabled,
		"sound": sound_enabled,
		"vibration": vibration_enabled,
		"fps": fps_limit,
		"graphics": graphics_quality,
		"language": language
	}

	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)

	if file == null:
		return false

	file.store_string(JSON.stringify(data, "\t"))
	file.close()
	return true


func load_settings() -> bool:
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

	music_enabled = bool(data.get("music", true))
	sound_enabled = bool(data.get("sound", true))
	vibration_enabled = bool(data.get("vibration", true))
	fps_limit = int(data.get("fps", 60))
	graphics_quality = str(data.get("graphics", "Medium"))
	language = str(data.get("language", "English"))

	Engine.max_fps = fps_limit
	return true
