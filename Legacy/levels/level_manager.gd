class_name LevelManager
extends Node3D

@export var finish_area : Area3D
@export var player_node : Player3D
@export var death_y_min : float = -20
@export var death_y_max : float = 100
@export var finish_time_label_3d : Label3D
@export_range(1, 3) var next_level : int
@export var audio_stream_player : AudioStreamPlayer

var player_timer_label : Label

var _finished : bool = false

func _process(_delta: float) -> void:
	if player_node.global_position.y <= death_y_min or player_node.global_position.y >= death_y_max:
		#print("Kill")
		player_node.get_logic().get_children().any(func(object : Variant): if object is Node and object.has_method("kill_player"): object.kill_player())

func set_up() -> void:
	if finish_area == null:
		return
	
	player_node.get_logic().get_children().any(set_player_timer)
	
	finish_area.body_entered.connect(_body_entered_finish_area)
	audio_stream_player.play()

func set_player_timer(node : Variant) -> void:
	if node is Node and "timer_l" in (node as Node):
		#print("Found timer node")
		player_timer_label = node.timer_l

func _level_complete() -> void:
	if player_timer_label and finish_time_label_3d and not _finished:
		_finished = true
		print("finished level with time %s" % PBFuncs.format_time(player_timer_label.time_elapsed))
		finish_time_label_3d.text = "Time:\n%s" % PBFuncs.format_time(player_timer_label.time_elapsed)
		await get_tree().create_timer(5).timeout
		IntersceneSaveManager.chnage_to_next_level(next_level)

func _ready() -> void:
	set_up.call_deferred()

func _body_entered_finish_area(body : Node3D) -> void:
	if body == player_node:
		_level_complete()
