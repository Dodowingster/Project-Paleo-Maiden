class_name NoActionGoalTrigger
extends Trigger

@onready var character : Character

func check_condition() -> bool:
	return character.state_manager.current_action_goal < character.state_manager.action_goal_total
