extends Control

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var credits: Control = $Credits

func _ready() -> void:
	play.call_deferred()

func play() -> void:
	var tm : Timer = Timer.new()
	add_child(tm)
	tm.start(100)
	
	var fade_in_tw : Tween = create_tween()
	
	fade_in_tw.tween_property(animated_sprite_2d, "modulate", Color.WHITE, .5)
	await fade_in_tw.finished
	
	animated_sprite_2d.play("default")
	await animated_sprite_2d.animation_finished
	await get_tree().create_timer(2).timeout
	
	var fade_out_tw : Tween = create_tween()
	
	fade_out_tw.tween_property(animated_sprite_2d, "modulate", Color(0.0, 0.0, 0.0, 0.0), .5)
	
	await fade_out_tw.finished
	
	var credits_in_tw : Tween = create_tween()
	
	credits_in_tw.tween_property(credits, "modulate", Color.WHITE, .5)
	await credits_in_tw.finished
	await get_tree().create_timer(3).timeout
	var credits_out_tw : Tween = create_tween()
	credits_out_tw.tween_property(credits, "modulate", Color(1.0, 1.0, 1.0, 0.0), .5)
	await credits_out_tw.finished
	print(tm.time_left)
	tm.stop()
	await get_tree().create_timer(.34).timeout
	
	return
