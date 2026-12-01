class_name MovementModifier
extends Resource

enum CombineMode { ADD, MULT, OVERRIDE }

@export var priority : int = 0
@export var block_lower_priorities : bool = true
@export var combine_mode : CombineMode = CombineMode.ADD
@export var deep_duplicate : bool = false
@export var id : StringName = &"Modifier"

func is_active(movement : PBMovementComponent) -> bool:
	return false

func get_move_speed(movement : PBMovementComponent, defualt_speed : float) -> float:
	return 0.0

func _init_modifier(movement : PBMovementComponent) -> void: pass

func _physics_process(movement : PBMovementComponent, delta : float) -> void: pass
