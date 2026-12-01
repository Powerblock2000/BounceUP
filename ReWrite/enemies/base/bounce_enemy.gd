class_name BounceEnemy
extends CharacterBody3D

@export var player_node : Player3D
@export var follow_area : Area3D
@export var affect_area : Area3D
@export var mesh_node : Node3D
@export var speed : float = 2.5
@export var hit_intensity : float = 20.0

@onready var original_y : float = global_position.y

var _enabled : bool = false

func setup_mesh_node() -> void:
	mesh_node.top_level = true

func _ready() -> void:
	if player_node != null and follow_area != null and affect_area != null:
		_enabled = true
		setup_mesh_node.call_deferred()
	else:
		print("Player node %s, follow area %s, or affect_area %s is null!")

var player_was_in_hit_area : bool = false
func _physics_process(_delta: float) -> void:
	#print(player_was_in_hit_area)
	
	if _enabled:
		#print("enabled")
		
		mesh_node.global_position = Vector3(global_position.x, original_y, global_position.z)
		
		var direction : Vector3 = global_position.direction_to(player_node.global_position)
		if follow_area.get_overlapping_bodies().has(player_node):
			velocity = direction * speed
		else:
			velocity = Vector3.ZERO
	
		if affect_area.get_overlapping_bodies().has(player_node):
			#print("Player in area")
			if not player_was_in_hit_area:
				#print("player not hit last frame")
				player_was_in_hit_area = true
				
				player_node.velocity += direction * hit_intensity
		else:
			player_was_in_hit_area = false
		
		move_and_slide()
