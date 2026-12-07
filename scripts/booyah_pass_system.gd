extends RefCounted
class_name MateFireBooyahPassSystem

const MAX_LEVEL := 50
const XP_PER_LEVEL := 1000

var pass_xp := 0
var pass_level := 1
var premium_unlocked := false
var claimed_free_rewards: Array[int] = []
var claimed_premium_rewards: Array[int] = []


func add_pass_xp(amount: int) -> void:
	if amount <= 0:
		return

	pass_xp += amount

	while pass_xp >= XP_PER_LEVEL and pass_level < MAX_LEVEL:
		pass_xp -= XP_PER_LEVEL
		pass_level += 1

	if pass_level >= MAX_LEVEL:
		pass_xp = 0


func unlock_premium() -> void:
	premium_unlocked = true


func can_claim_free_reward(level: int) -> bool:
	return (
		level >= 1
		and level <= pass_level
		and level <= MAX_LEVEL
		and not claimed_free_rewards.has(level)
	)


func can_claim_premium_reward(level: int) -> bool:
	return (
		premium_unlocked
		and level >= 1
		and level <= pass_level
		and level <= MAX_LEVEL
		and not claimed_premium_rewards.has(level)
	)


func claim_free_reward(level: int) -> bool:
	if not can_claim_free_reward(level):
		return false

	claimed_free_rewards.append(level)
	return true


func claim_premium_reward(level: int) -> bool:
	if not can_claim_premium_reward(level):
		return false

	claimed_premium_rewards.append(level)
	return true


func get_progress() -> Dictionary:
	return {
		"level": pass_level,
		"xp": pass_xp,
		"xp_required": XP_PER_LEVEL,
		"max_level": MAX_LEVEL,
		"premium": premium_unlocked
	}
