class_name StatCompSta
extends Node

@onready var base_min_sta : int
@onready var base_max_sta : int
@onready var final_min_sta : int
@onready var final_max_sta : int

func setup_component(char_node: Character) -> StatCompSta:
	base_min_sta = char_node.character_data.min_sta
	final_min_sta = base_min_sta
	base_max_sta = char_node.character_data.max_sta
	final_max_sta = base_max_sta
	print(
		owner.character_name + "'s SPD set to " + str(final_min_sta) + 
		" (base_min_sta: " + str(base_min_sta) + ")"
	)

	return self

func set_sta(val: int) -> void:
	final_min_sta = val
	if final_min_sta > base_min_sta:
		final_min_sta = base_min_sta
	elif final_min_sta < 0:
		final_min_sta = 0

	print(
		owner.character_name + "'s SPD set to " + str(final_min_sta) + 
		" (base_min_sta: " + str(base_min_sta) + ")"
	)

func reset_sta() -> void:
	final_min_sta = base_min_sta
	final_max_sta = base_max_sta
	print(
		owner.character_name + "'s SPD reset to " + str(final_min_sta) + 
		" (base_min_sta: " + str(base_min_sta) + ")"
	)
