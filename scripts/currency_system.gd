class_name MateFireCurrencySystem
extends RefCounted


static func add_gold(profile: MateFireProfile, amount: int) -> bool:
	if amount <= 0:
		return false

	profile.gold += amount
	return true


static func spend_gold(profile: MateFireProfile, amount: int) -> bool:
	if amount <= 0 or profile.gold < amount:
		return false

	profile.gold -= amount
	return true


static func add_diamonds(profile: MateFireProfile, amount: int) -> bool:
	if amount <= 0:
		return false

	profile.diamonds += amount
	return true


static func spend_diamonds(profile: MateFireProfile, amount: int) -> bool:
	if amount <= 0 or profile.diamonds < amount:
		return false

	profile.diamonds -= amount
	return true


static func get_balance(profile: MateFireProfile) -> Dictionary:
	return {
		"gold": profile.gold,
		"diamonds": profile.diamonds
	}
