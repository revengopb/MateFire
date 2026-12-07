extends RefCounted
class_name MateFireBadgeSystem

const BADGES := {
	"V": {
		"title": "Verified Creator",
		"description": "For approved content creators.",
		"color": Color("#ffc928")
	},
	"PRO": {
		"title": "Professional Player",
		"description": "For approved esports players.",
		"color": Color("#ff8a18")
	},
	"C": {
		"title": "Craftland Creator",
		"description": "For top eligible Craftland creators.",
		"color": Color("#36d9ed")
	},
	"FF MOD": {
		"title": "Mate Fire Moderator",
		"description": "For authorized Mate Fire moderators.",
		"color": Color("#ff4545")
	}
}


static func get_all_badges() -> Array:
	return BADGES.keys()


static func get_badge_info(badge_name: String) -> Dictionary:
	if not BADGES.has(badge_name):
		return {}

	return BADGES[badge_name].duplicate(true)


static func is_valid_badge(badge_name: String) -> bool:
	return BADGES.has(badge_name)


static func get_badge_title(badge_name: String) -> String:
	if not BADGES.has(badge_name):
		return ""

	return str(BADGES[badge_name]["title"])


static func get_badge_description(badge_name: String) -> String:
	if not BADGES.has(badge_name):
		return ""

	return str(BADGES[badge_name]["description"])
