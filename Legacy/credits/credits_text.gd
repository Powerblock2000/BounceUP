extends Label

signal done

@export_multiline() var show_text : Array[String] = []
@export_range(0.0, 1000.0, 0.00001) var total_time : float = 5.0

@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"
@onready var color_rect: ColorRect = $"../ColorRect"
@onready var cont: FancyButton = $"../MarginContainer/Control/cont"

func show_text_rec() -> void:
	var finished : bool = false
	var idx : int = 0
	var time_per_text : float = total_time / show_text.size()
	
	while not finished:
		text = show_text[idx]
		modulate = Color.WHITE
		
		await get_tree().create_timer(time_per_text - (time_per_text * .3)).timeout
		var tw_o : Tween = create_tween()
		tw_o.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), (time_per_text * .3))
		await tw_o.finished
		idx += 1
		if show_text.size() == idx:
			finished = true
	
	return

func _ready() -> void:
	show()
	await get_tree().process_frame
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	#var latency = AudioServer.get_time_to_next_mix() + AudioServer.get_output_latency()
	audio_stream_player.play()
	#await get_tree().create_timer(latency).timeout
	await show_text_rec()
	hide()
	var tw : Tween = create_tween()
	tw.tween_property(color_rect, "modulate", Color(1.0, 1.0, 1.0, 0.0), .5)
	await tw.finished
	var idx : int = 0
	while idx <= show_text.size() - 1:
		var l : Label = Label.new()
		l.custom_minimum_size.x = 218.4
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.text = show_text[idx]
		%GridContainer.add_child(l)
		await get_tree().create_timer(.5).timeout
		idx += 1
	
	cont.show()
	
	done.emit()

func _on_cont_pressed() -> void:
	var scene : PackedScene = await PBFuncs.load_in_bg("res://main_menu/main_menu.tscn")
	
	get_tree().change_scene_to_packed(scene)
