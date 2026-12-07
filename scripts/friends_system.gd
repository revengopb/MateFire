extends RefCounted
class_name MateFireFriendsSystem

var friends: Array[Dictionary] = []
var incoming_requests: Array[String] = []
var outgoing_requests: Array[String] = []


func send_request(player_uid: String) -> bool:
	player_uid = player_uid.strip_edges()

	if player_uid.is_empty():
		return false

	if player_uid in incoming_requests:
		return false

	if player_uid in outgoing_requests:
		return false

	if _is_friend(player_uid):
		return false

	outgoing_requests.append(player_uid)
	return true


func receive_request(player_uid: String) -> bool:
	player_uid = player_uid.strip_edges()

	if player_uid.is_empty():
		return false

	if _is_friend(player_uid):
		return false

	if player_uid in incoming_requests:
		return false

	incoming_requests.append(player_uid)
	return true


func accept_request(player_uid: String) -> bool:
	if not incoming_requests.has(player_uid):
		return false

	incoming_requests.erase(player_uid)

	friends.append({
		"uid": player_uid,
		"nickname": "PLAYER",
		"online": false
	})

	return true


func reject_request(player_uid: String) -> bool:
	if not incoming_requests.has(player_uid):
		return false

	incoming_requests.erase(player_uid)
	return true


func remove_friend(player_uid: String) -> bool:
	for i in range(friends.size()):
		if str(friends[i]["uid"]) == player_uid:
			friends.remove_at(i)
			return true

	return false


func _is_friend(player_uid: String) -> bool:
	for friend in friends:
		if str(friend["uid"]) == player_uid:
			return true

	return false


func get_friends() -> Array[Dictionary]:
	return friends.duplicate(true)


func get_incoming_requests() -> Array[String]:
	return incoming_requests.duplicate()


func get_outgoing_requests() -> Array[String]:
	return outgoing_requests.duplicate()


func get_friend_count() -> int:
	return friends.size()
