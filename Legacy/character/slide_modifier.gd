class_name SlideModifier
extends MovementModifier

@export var slide_speed : float = 12.0
@export var slide_friction : float = 4.0
@export var slide_input : StringName = &"MV_ctl"

var _slide_speed : float
var is_sliding : bool = false
var slide_dir : Vector3 = Vector3.ZERO

var original_camera_pos : Vector3

func _init_modifier(movement : PBMovementComponent) -> void:
	_slide_speed = slide_speed
	original_camera_pos = movement.camera_pos
	combine_mode = CombineMode.OVERRIDE

func _physics_process(movement : PBMovementComponent, delta : float) -> void:
	var player : Player3D = movement.player_node
	
	if player.is_on_floor() and Input.is_action_pressed(slide_input):
		if not is_sliding:
			#print("Starting slide!")
			slide_dir = movement._wish_dir
			if slide_dir != Vector3.ZERO:
				is_sliding = true
		
		if is_sliding:
			movement.camera_pos.y = lerpf(movement.camera_pos.y, original_camera_pos.y - .8, .5)
			player.velocity = slide_dir * _slide_speed
			_slide_speed = max(_slide_speed - slide_friction * delta, 0.0)
			
			if _slide_speed <= 2.0 or Input.is_action_just_pressed(movement.input[4]):
				_slide_speed = slide_speed
				is_sliding = false
	else:
		is_sliding = false
	
	if is_sliding == false:
		movement.camera_pos.y = lerpf(movement.camera_pos.y, original_camera_pos.y, .5)
		
	#print("Slide stats\nSpeed: %s\nslide dir: %s\nis sliding: %s" % [_slide_speed, slide_dir, is_sliding])

func get_move_speed(_movement : PBMovementComponent, defualt_speed : float) -> float:
	if is_sliding:
		return slide_speed
	return defualt_speed
