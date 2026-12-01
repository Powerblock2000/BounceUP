extends Node

@onready var animation_player: AnimationPlayer = $"../../Lose/AnimationPlayer"
@onready var play: FancyButton = $"../../Lose/Play"
@onready var player_3d: Player3D = $"../.."
@onready var timer: Label = $"../../Time/Label"
@onready var lose: Control = $"../../Lose"
@onready var camera_3d: Camera3D = $"../../Camera3D"
@onready var item_component: ItemComponent = $"../../Components/ItemComponent"

@onready var player_original_transform : Transform3D = player_3d.transform
@onready var camera_original_transform : Transform3D = camera_3d.transform

var player_killed : bool = false

func kill_player() -> void:
	if player_killed: return
	player_killed = true
	for e in get_tree().get_nodes_in_group("TestingEnemies"):
		e.reset_pos()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	animation_player.play("Lose")
	play.disabled = true
	await animation_player.animation_finished
	play.disabled = false
	await play.pressed
	death_func()

func death_func() -> void:
	
	if get_tree().get_first_node_in_group("minor_audio") != null and get_tree().get_first_node_in_group("major_audio") != null:
		get_tree().get_first_node_in_group("minor_audio").play()
		get_tree().get_first_node_in_group("major_audio").stop()
	
	for i in get_tree().get_nodes_in_group("ItemArea3D"):
		i.reset()
	
	for e in get_tree().get_nodes_in_group("TestingEnemies"):
		e.reset_pos()
	
	item_component.inventory.clear()
	player_3d.global_position = player_original_transform.origin
	player_3d.velocity = Vector3.ZERO
	player_3d.rotation = player_original_transform.basis.get_euler()
	camera_3d.rotation = camera_original_transform.basis.get_euler()
	lose.hide()
	timer.reset()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	player_killed = false
