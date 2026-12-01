class_name ItemComponent
extends BaseComponent

signal item_picked_up(item: Item, inv_return : Inventory.InvReturn)

@export var inventory_slots : int = 6
@export var pickup_area : Area3D
@export var pb_movement : PBMovementComponent ## Not required, if set it will send items to an item parser.
@export var item_parser_id : StringName = &""

@onready var inventory : Inventory = Inventory.new(inventory_slots)

func refresh_items() -> void:
	for item in inventory.get_all_items():
		var modifier : MovementModifier = pb_movement.get_modifier(item_parser_id)
		if modifier != null and modifier is BaseItemParser:
			(modifier as BaseItemParser)._item_set(item.get_item())

func _inv_changed(change : StringName, item_id : int) -> void:
	if change == &"RM_all":
		_reset()

func _reset() -> void:
	var mod : MovementModifier = pb_movement.get_modifier(item_parser_id)
	if mod is MovementItemParser:
		mod._reset()

func _ready() -> void:
	await get_tree().process_frame
	pickup_area.area_entered.connect(_area_entered_pickup_area)
	inventory.inventory_changed.connect(_inv_changed)

func _area_entered_pickup_area(body : Area3D) -> void:
	if body is ItemArea3D:
		print("Area found item")
		var inv_err : Inventory.InvReturn = inventory.add_item(body.item_id)
		if inv_err.success != true : return
		var item : Item = inventory.get_item(-1, inv_err.inv_id)
		
		var modifier : MovementModifier = pb_movement.get_modifier(item_parser_id)
		if modifier != null and modifier is BaseItemParser:
			if not (modifier as BaseItemParser)._item_set(item) == true:
				return
			(modifier as BaseItemParser).item_component = self
		body.pickup()
		item_picked_up.emit(item, inv_err)
