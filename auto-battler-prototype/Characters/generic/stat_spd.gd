class_name StatCompSpd
extends Node

@onready var base_spd : int
@onready var final_spd : int
@export var stat_manager : StatManager
@export var def_stat : Node

func setup_component(char_node: Character) -> StatCompSpd:
	base_spd = char_node.character_data.spd
	final_spd = base_spd
	print(
		owner.character_name + "'s SPD set to " + str(final_spd) + 
		" (base_spd: " + str(base_spd) + ")"
	)

	return self

func set_spd(val: int) -> void:
	final_spd = val
	if final_spd > base_spd:
		final_spd = base_spd
	elif final_spd < 0:
		final_spd = 0

	print(
		owner.character_name + "'s SPD set to " + str(final_spd) + 
		" (base_spd: " + str(base_spd) + ")"
	)

func reset_spd() -> void:
	final_spd = base_spd
	print(
		owner.character_name + "'s SPD reset to " + str(final_spd) + 
		" (base_spd: " + str(base_spd) + ")"
	)
