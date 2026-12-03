class_name StatCompDef
extends Node

@onready var base_def : int
@onready var final_def : int
@export var stat_manager : StatManager
@export var def_stat : Node

func setup_component(char_node: Character) -> StatCompDef:
	base_def = char_node.character_data.def
	final_def = base_def
	print(
		owner.character_name + "'s def set to " + str(final_def) + 
		" (base_def: " + str(base_def) + ")"
	)

	return self

func set_def(val: int) -> void:
	final_def = val
	if final_def > base_def:
		final_def = base_def
	elif final_def < 0:
		final_def = 0

	print(
		owner.character_name + "'s def set to " + str(final_def) + 
		" (base_def: " + str(base_def) + ")"
	)

func reset_def() -> void:
	final_def = base_def
	print(
		owner.character_name + "'s def reset to " + str(final_def) + 
		" (base_def: " + str(base_def) + ")"
	)
