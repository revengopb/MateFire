class_name MateFireWeaponSystem
extends RefCounted

const WEAPONS := [
	{
		"id": "mf_rifle_01",
		"name": "Viper AR",
		"type": "Assault Rifle",
		"damage": 48,
		"range": 75,
		"rate": 65,
		"accuracy": 72,
		"magazine": 30,
		"reload": 2.4
	},
	{
		"id": "mf_smg_01",
		"name": "Pulse SMG",
		"type": "SMG",
		"damage": 32,
		"range": 38,
		"rate": 88,
		"accuracy": 62,
		"magazine": 36,
		"reload": 1.8
	},
	{
		"id": "mf_sniper_01",
		"name": "Frost SR",
		"type": "Sniper",
		"damage": 90,
		"range": 100,
		"rate": 22,
		"accuracy": 95,
		"magazine": 5,
		"reload": 3.2
	},
	{
		"id": "mf_shotgun_01",
		"name": "Thunder SG",
		"type": "Shotgun",
		"damage": 85,
		"range": 25,
		"rate": 35,
		"accuracy": 48,
		"magazine": 6,
		"reload": 2.8
	},
	{
		"id": "mf_pistol_01",
		"name": "Falcon Pistol",
		"type": "Pistol",
		"damage": 38,
		"range": 35,
		"rate": 50,
		"accuracy": 70,
		"magazine": 12,
		"reload": 1.5
	}
]


static func get_all_weapons() -> Array:
	return WEAPONS.duplicate(true)


static func get_weapon(weapon_id: String) -> Dictionary:
	for weapon in WEAPONS:
		if weapon["id"] == weapon_id:
			return weapon.duplicate(true)

	return {}


static func get_weapons_by_type(weapon_type: String) -> Array:
	var result: Array = []

	for weapon in WEAPONS:
		if weapon["type"] == weapon_type:
			result.append(weapon.duplicate(true))

	return result


static func get_weapon_types() -> Array:
	return [
		"Assault Rifle",
		"SMG",
		"Sniper",
		"Shotgun",
		"Pistol"
	]
