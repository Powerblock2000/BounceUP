extends Control

signal web_start

@onready var settings: CenterContainer = $Settings
@onready var volume: HSlider = $Settings/PanelContainer/MarginContainer/TabContainer/Audio/Volume
@onready var window_mode: OptionButton = $Settings/PanelContainer/MarginContainer/TabContainer/Graphics/OptionButton
@onready var skip_cutscenes: CheckBox = $Settings/PanelContainer/MarginContainer/TabContainer/Cutscenes/SkipCutscenes
@onready var loading: ColorRect = $Loading
@onready var loading_status: Label = $Loading/Status
@onready var intro: ColorRect = $Intro
@onready var intro_text: Label = $Intro/CenterContainer/IntroText
@onready var mm: VBoxContainer = $CenterContainer/PanelContainer/MM
@onready var levels: MarginContainer = %Levels
@onready var start_web: Button = $StartWeb
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

const MOUSE_1 = preload("uid://bgy5dple8x28e")
const MOUSE_2 = preload("uid://de8t56ffqaybq")
const MOUSE_3 = preload("uid://u8x0u3vipuk6")

func _on_start_web_pressed() -> void:
	web_start.emit()

func _ready() -> void:
	#Input.set_custom_mouse_cursor(MOUSE_1, Input.CURSOR_ARROW)
	#Input.set_custom_mouse_cursor(MOUSE_2, Input.CURSOR_POINTING_HAND)
	#Input.set_custom_mouse_cursor(MOUSE_3, Input.CURSOR_IBEAM)
	
	if OS.has_feature("web"):
		await web_start
	start_web.hide()
	
	
	load_settings.call_deferred()
	if not IntersceneSaveManager.skip_intro:
		_play_animations.call_deferred()

func _play_animations():
	audio_stream_player.play()
	intro.show()
	await intro_text.done
	var fade_out_tw : Tween = create_tween()
	fade_out_tw.tween_property(intro, "modulate", Color(1.0, 1.0, 1.0, 0.0), .1)
	await fade_out_tw.finished
	intro.hide()

func load_scene(scene_path : String) -> void:
	loading.show()
	var scene : PackedScene = await PBFuncs.load_in_bg(scene_path)
	if scene == null:
		await get_tree().create_timer(2).timeout
		loading.hide()
	
	get_tree().change_scene_to_packed(scene)

func _play() -> void:
	#get_tree().change_scene_to_file("res://testing/testing.tscn")
	mm.hide()
	levels.show()

func _leave() -> void:
	get_tree().quit()

func _on_volume_drag_ended(_value_changed: bool) -> void:
	IntersceneSaveManager.volume = volume.value

func _on_skip_cutscenes_toggled(toggled_on: bool) -> void:
	IntersceneSaveManager.skip_cutscenes = toggled_on

func _on_close_pressed() -> void:
	settings.hide()
	
	save_settings()

func load_settings() -> void:
	if FileAccess.file_exists("user://settings.cfg"):
		var cfg : ConfigFile = ConfigFile.new()
		cfg.load("user://settings.cfg")
		IntersceneSaveManager.skip_cutscenes = cfg.get_value("settings", "skip_cutscenes")
		IntersceneSaveManager.volume = cfg.get_value("settings", "volume")
		if cfg.has_section_key("settings", "window_mode") and not IntersceneSaveManager.skip_intro:
			DisplayServer.window_set_mode(cfg.get_value("settings", "window_mode"))
		
		volume.value = IntersceneSaveManager.volume
		skip_cutscenes.button_pressed = IntersceneSaveManager.skip_cutscenes
		
		if DisplayServer.window_get_mode() == DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN:
			window_mode.selected = 1
		else:
			window_mode.selected = 0
	if FileAccess.file_exists("user://boss.cfg"):
		print("loading boss")
		var cfg : ConfigFile = ConfigFile.new()
		cfg.load("user://boss.cfg")
		IntersceneSaveManager.boss_unlocked = cfg.get_value("boss", "unlocked")
	
	print(IntersceneSaveManager.boss_unlocked)
	
	$CenterContainer/PanelContainer/Levels/VBoxContainer/HBoxContainer/B.disabled = !IntersceneSaveManager.boss_unlocked

func save_settings() -> void:
	var cfg : ConfigFile = ConfigFile.new()
	cfg.set_value("settings", "skip_cutscenes", IntersceneSaveManager.skip_cutscenes)
	cfg.set_value("settings", "volume", IntersceneSaveManager.volume)
	cfg.set_value("settings", "window_mode", DisplayServer.window_get_mode())
	cfg.save("user://settings.cfg")

func _on_settings_pressed() -> void:
	settings.show()

func _on_option_button_item_selected(index: int) -> void:
	if index == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	if index == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func _on_back_pressed() -> void:
	mm.show()
	levels.hide()

func _on_tutorial_pressed() -> void:
	load_scene("res://levels/level_1.tscn")

func _on_l_1_pressed() -> void:
	load_scene("res://levels/level_2.tscn")

func _on_b_pressed() -> void:
	load_scene("res://testing/testing.tscn")
