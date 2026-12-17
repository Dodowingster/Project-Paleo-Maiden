class_name RangeTrigger
extends Trigger

@export var min_range : float
@export var max_range : float
@onready var character : Character

func check_condition() -> bool:
	return character.state_manager.distance >= min_range and character.state_manager.distance <= max_range
