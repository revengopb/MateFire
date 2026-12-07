class_name MateFireStatsSystem
extends RefCounted

var matches_played := 0
var matches_won := 0
var kills := 0
var deaths := 0
var headshots := 0
var damage_dealt := 0
var survival_seconds := 0
var booyahs := 0
var cs_wins := 0
var cs_losses := 0


func record_match(
	match_kills: int,
	match_deaths: int,
	match_headshots: int,
	match_damage: int,
	survival_time: int,
	won: bool,
	is_cs: bool = false
) -> void:
	matches_played += 1
	kills += maxi(0, match_kills)
	deaths += maxi(0, match_deaths)
	headshots += maxi(0, match_headshots)
	damage_dealt += maxi(0, match_damage)
	survival_seconds += maxi(0, survival_time)

	if won:
		matches_won += 1
		booyahs += 1

	if is_cs:
		if won:
			cs_wins += 1
		else:
			cs_losses += 1


func get_kd_ratio() -> float:
	if deaths == 0:
		return float(kills)

	return float(kills) / float(deaths)


func get_win_rate() -> float:
	if matches_played == 0:
		return 0.0

	return float(matches_won) / float(matches_played) * 100.0


func get_headshot_rate() -> float:
	if kills == 0:
		return 0.0

	return float(headshots) / float(kills) * 100.0


func get_stats() -> Dictionary:
	return {
		"matches_played": matches_played,
		"matches_won": matches_won,
		"kills": kills,
		"deaths": deaths,
		"headshots": headshots,
		"damage_dealt": damage_dealt,
		"survival_seconds": survival_seconds,
		"booyahs": booyahs,
		"cs_wins": cs_wins,
		"cs_losses": cs_losses,
		"kd_ratio": get_kd_ratio(),
		"win_rate": get_win_rate(),
		"headshot_rate": get_headshot_rate()
	}


func load_stats(data: Dictionary) -> void:
	matches_played = int(data.get("matches_played", 0))
	matches_won = int(data.get("matches_won", 0))
	kills = int(data.get("kills", 0))
	deaths = int(data.get("deaths", 0))
	headshots = int(data.get("headshots", 0))
	damage_dealt = int(data.get("damage_dealt", 0))
	survival_seconds = int(data.get("survival_seconds", 0))
	booyahs = int(data.get("booyahs", 0))
	cs_wins = int(data.get("cs_wins", 0))
	cs_losses = int(data.get("cs_losses", 0))
