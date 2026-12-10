class_name StatCompSpd
extends Node

# MALLEABLE STATS
@onready var base_spd : int
@onready var final_spd : int

# STATIC STATS
## Modifies base forward movement speed
@onready var forward_spd_mult: float
## Modifies base backward movement speed
@onready var backward_spd_mult: float
## Modifies dash forward movement speed
@onready var forward_dash_spd_mult: float
## Modifies dash backward movement speed
@onready var backward_dash_spd_mult: float

func setup_component(char_node: Character) -> StatCompSpd:
	base_spd = char_node.character_data.spd
	final_spd = base_spd
	
	# Static stats
	forward_spd_mult = char_node.character_data.forward_spd_mult
	backward_spd_mult = char_node.character_data.backward_spd_mult
	forward_dash_spd_mult = char_node.character_data.forward_dash_spd_mult
	backward_dash_spd_mult = char_node.character_data.backward_dash_spd_mult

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
