extends MovementItemBase

@export var dash_speed : float = 20
@export var dash_time : float = .3

var is_dashing : bool = false

func _item_triggered(movement : PBMovementComponent, modifier : MovementItemParser, item_component : ItemComponent) -> void:
	if is_dashing:
		return
	
	#print("activated")
	item_component.inventory.remove_item(id)
	is_dashing = true
	
	var original_grav : float = movement.gravity_intensity
	movement.gravity_intensity = 0
	
	movement.movement_override = true
	var player : Player3D = movement.player_node
	var look_dir : Vector3 = -movement.camera_node.global_basis.z
	look_dir = look_dir.normalized()
	
	if look_dir == Vector3.ZERO:
		look_dir = -player.global_transform.basis.z
	
	player.velocity = look_dir * dash_speed
	
	var timer : float = 0.0
	while timer < dash_time:
		var delta : float = movement.get_process_delta_time()
		timer += delta
		
		player.velocity = look_dir * dash_speed
		await movement.get_tree().process_frame
		
		if not is_instance_valid(player):
			return
	
	#modifier.priority = original_priority
	#modifier.combine_mode = original_combine_mode
	movement.gravity_intensity = original_grav
	movement.movement_override = false
	movement.speed_mod = 1
	
	is_dashing = false
	modifier._active_item = null
	return
	#print("de-activated")
