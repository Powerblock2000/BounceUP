extends Label

signal done

@export_multiline() var show_text : Array[String] = []
@export var total_time : float = 5.0

func show_text_rec() -> void:
	var finished : bool = false
	var idx : int = 0
	var time_per_item : float = total_time / show_text.size()
	while not finished:
		text = show_text[idx]
		var tw_i : Tween = create_tween()
		tw_i.tween_property(self, "modulate", Color.WHITE, .5)
		await tw_i.finished
		
		await get_tree().create_timer(time_per_item - .75).timeout
		var tw_o : Tween = create_tween()
		tw_o.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), .25)
		await tw_o.finished
		idx += 1
		if show_text.size() == idx:
			finished = true
	
	return

func _ready() -> void:
	show()
	await get_tree().process_frame
	await show_text_rec()
	hide()
	done.emit()
