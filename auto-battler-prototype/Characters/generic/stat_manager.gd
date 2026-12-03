class_name StatManager
extends Node

## Base stat to calculate attack damage from
@onready var atk: int
## Base stat to calculate damage taken
@onready var def: int
## Determines general move speed (in pixels I think?)
@onready var spd: int
## Minimum stamina roll to add to action goal
@onready var min_sta: int
## Maximum stamina roll to add to action goal
@onready var max_sta: int

## Modifies base forward movement speed
@onready var forward_spd_mult: float
## Modifies base backward movement speed
@onready var backward_spd_mult: float
## Modifies dash forward movement speed
@onready var forward_dash_spd_mult: float
## Modifies dash backward movement speed
@onready var backward_dash_spd_mult: float

var hp_component: StatCompHp
var atk_component: StatCompAtk
var def_component: StatCompDef
var spd_component: StatCompSpd
var sta_component: StatCompSta

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	setup_stats()

## Initialises stats for the characters. Only works when the parent node is of type Character.
func setup_stats() -> void:
	var char_node: Character = get_parent()
	
	# Malleable stats
	# min_sta = char_node.character_data.min_sta
	# max_sta = char_node.character_data.max_sta
	if $HP:
		hp_component = $HP.setup_component(char_node)
		print("HP Component attached to " + owner.character_name)
	else:
		push_warning("No HP component in " + owner.character_name)
	if $ATK:
		atk_component = $ATK.setup_component(char_node)
		print("ATK Component attached to " + owner.character_name)
	else:
		push_warning("No ATK component in " + owner.character_name)
	if $DEF:
		def_component = $DEF.setup_component(char_node)
		print("DEF Component attached to " + owner.character_name)
	else:
		push_warning("No DEF component in " + owner.character_name)
	if $SPD:
		spd_component = $SPD.setup_component(char_node)
		print("SPD Component attached to " + owner.character_name)
	else:
		push_warning("No SPD component in " + owner.character_name)
	if $STA:
		sta_component = $STA.setup_component(char_node)
		print("STA Component attached to " + owner.character_name)
	else:
		push_warning("No STA component in " + owner.character_name)

	# Static stats
	forward_spd_mult = char_node.character_data.forward_spd_mult
	backward_spd_mult = char_node.character_data.backward_spd_mult
	forward_dash_spd_mult = char_node.character_data.forward_dash_spd_mult
	backward_dash_spd_mult = char_node.character_data.backward_dash_spd_mult
