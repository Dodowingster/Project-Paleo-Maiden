class_name StatCompAtk
extends Node

@onready var base_atk : int
@onready var final_atk : int
@export var stat_manager : StatManager
@export var def_stat : Node

func setup_component(char_node: Character) -> StatCompAtk:
	base_atk = char_node.character_data.base_atk
	# final_atk = char_node.character_data.final_atk
	final_atk = base_atk
	print(
		owner.character_name + "'s ATK set to " + str(final_atk) + 
		" (base_atk: " + str(base_atk) + ")"
	)

	return self

func set_atk(val: int) -> void:
	final_atk = val
	if final_atk > base_atk:
		final_atk = base_atk
	elif final_atk < 0:
		final_atk = 0

	print(
		owner.character_name + "'s ATK set to " + str(final_atk) + 
		" (base_atk: " + str(base_atk) + ")"
	)

func reset_atk() -> void:
	final_atk = base_atk
	print(
		owner.character_name + "'s ATK reset to " + str(final_atk) + 
		" (base_atk: " + str(base_atk) + ")"
	)
