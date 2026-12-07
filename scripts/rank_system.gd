extends RefCounted
class_name MateFireRankSystem

const RANKS := [
	"Bronze",
	"Silver",
	"Gold",
	"Platinum",
	"Diamond",
	"Heroic",
	"Elite Heroic",
	"Master",
	"Elite Master",
	"Grand Master"
]

static func get_rank(points: int) -> String:
	var index := clampi(points / 1000, 0, RANKS.size() - 1)
	return RANKS[index]


static func get_rank_progress(points: int) -> float:
	return float(points % 1000) / 1000.0


static func get_next_rank_points(points: int) -> int:
	if points >= 9000:
		return 9000
	return (int(points / 1000) + 1) * 1000


static func get_rank_list() -> Array:
	return RANKS.duplicate()


static func get_rank_name(points: int, mode: String) -> String:
	return mode + " - " + get_rank(points)
