extends Node

@onready var in_game_ui: CenterContainer = $"../../InGameUi"
@onready var timer_l: Label = $"../../Time/Label"
@onready var death_logic: Node = $"../DeathLogic"
@onready var components: ComponentsManager = %Components
@onready var loading: ColorRect = $"../../InGameUi/loading"
@onready var item_component: ItemComponent = $"../../Components/ItemComponent"
@onready var items_display: VBoxContainer = %ItemsDisplay

var items : Dictionary[Item, Dictionary] = {}

const ITEM_DISPLAY_INV = preload("uid://bgvncunttjyea")

func _ready() -> void:
	await get_tree().process_frame
	item_component.item_picked_up.connect(_item_pickup)
	item_component.inventory.inventory_changed.connect(_inv_changed)
	for s in item_component.inventory.size:
		items_display.add_child(ITEM_DISPLAY_INV.instantiate())

func _inv_changed(change : String, item_id : int) -> void:
	if change == &"RM_item":
		_item_remove(item_id)
	elif change == &"RM_count":
		_item_remove_count(item_id)
	elif change == &"RM_all":
		_reset()

func _reset() -> void:
	for i in items:
		(items[i]["item_display"] as ItemDisplayInv).count = 0
		(items[i]["item_display"] as ItemDisplayInv).item = null

func _item_remove(item_id: int) -> void:
	var item_display : ItemDisplayInv = null
	for i in items:
		if i.id == item_id:
			item_display = items[i]["item_display"]
	
	item_display.item = null

func _item_remove_count(item_id: int) -> void:
	var count : int = item_component.inventory.get_inv_item(item_id).count
	var item_display : ItemDisplayInv = null
	for i in items:
		if i.id == item_id:
			item_display = items[i]["item_display"]
	
	item_display.count = count

func _item_pickup(item : Item, inv_return : Inventory.InvReturn) -> void:
	var idx : int = 0
	for i in item_component.inventory.get_all_items():
		print("Name : %s, count : %s" % [i.get_item().display_name, i.count])
		(items_display.get_children()[idx] as ItemDisplayInv).count = i.count
		(items_display.get_children()[idx] as ItemDisplayInv).item = item
		items[i.get_item()] = {"inv_return" : inv_return, "item_display" : items_display.get_children()[idx]}
		
		idx += 1
	
	#items[item] = inv_return.inv_id

func resume() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	timer_l.timer_on = true
	get_tree().paused = false
	
	in_game_ui.hide()

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("KY_escape"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		timer_l.timer_on = false
		in_game_ui.show()
		get_tree().paused = true

func _on_resume_pressed() -> void:
	resume()

func _on_reset_pressed() -> void:
	death_logic.death_func()
	
	resume()

func _on_main_menu_pressed() -> void:
	loading.show()
	IntersceneSaveManager.skip_intro = true
	var packed_scene : PackedScene = await PBFuncs.load_in_bg("res://main_menu/main_menu.tscn")
	get_tree().paused = false
	
	get_tree().change_scene_to_packed(packed_scene)
