extends RefCounted
class_name MateFireCraftlandSystem

var maps: Array[Dictionary] = []


func create_map(
	map_name: String,
	creator_name: String,
	description: String
) -> Dictionary:
	var new_map := {
		"id": "CL-" + str(randi_range(100000, 999999)),
		"name": map_name.strip_edges(),
		"creator": creator_name.strip_edges(),
		"description": description.strip_edges(),
		"likes": 0,
		"views": 0,
		"published": false
	}

	if new_map["name"].is_empty():
		return {}

	maps.append(new_map)
	return new_map.duplicate(true)


func publish_map(map_id: String) -> bool:
	for map in maps:
		if str(map["id"]) == map_id:
			map["published"] = true
			return true

	return false


func add_view(map_id: String) -> bool:
	for map in maps:
		if str(map["id"]) == map_id:
			map["views"] = int(map["views"]) + 1
			return true

	return false


func add_like(map_id: String) -> bool:
	for map in maps:
		if str(map["id"]) == map_id:
			map["likes"] = int(map["likes"]) + 1
			return true

	return false


func get_map(map_id: String) -> Dictionary:
	for map in maps:
		if str(map["id"]) == map_id:
			return map.duplicate(true)

	return {}


func get_published_maps() -> Array[Dictionary]:
	var result: Array[Dictionary] = []

	for map in maps:
		if bool(map["published"]):
			result.append(map.duplicate(true))

	return result


func get_top_creator() -> String:
	var creator_scores: Dictionary = {}

	for map in maps:
		if not bool(map["published"]):
			continue

		var creator := str(map["creator"])
		var score := int(map["likes"]) + int(map["views"])

		creator_scores[creator] = (
			int(creator_scores.get(creator, 0)) + score
		)

	var top_creator := ""
	var highest_score := -1

	for creator in creator_scores:
		if int(creator_scores[creator]) > highest_score:
			highest_score = int(creator_scores[creator])
			top_creator = str(creator)

	return top_creator
