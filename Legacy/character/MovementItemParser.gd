class_name MovementItemParser
extends BaseItemParser

var _registered_items : Dictionary = {}
var _active_item : MovementItemBase = null

func is_active(_movement : PBMovementComponent) -> bool:
	if _active_item != null:
		return true
	return false

func _reset() -> void:
	_active_item = null
	_registered_items.clear()
	if item_component != null:
		print("REFRESH!")
		item_component.refresh_items()

func activate_item(item: MovementItemBase, movement : PBMovementComponent):
	_active_item = item
	await item._item_triggered(movement, self, item_component)
	_registered_items.clear()
	item_component.refresh_items()

func get_move_speed(movement : PBMovementComponent, defualt_speed : float) -> float:
	#print("getting speed")
	if _active_item != null:
		return _active_item.get_ground_speed(movement, self, defualt_speed)
	return defualt_speed

func _physics_process(movement : PBMovementComponent, _delta : float) -> void:
	#print("%s" % self)
	for i in _registered_items.keys():
		#print(i)
		if Input.is_action_just_pressed(i) and _active_item == null:
			#print("Activated item")
			activate_item(_registered_items[i], movement)

func _item_set(item : Item) -> bool:
	#print("SELF: %s" % self)
	#print("Item found")
	if item is MovementItemBase:
		#print("Item is a movement item")
		_registered_items[item.input] = item
		print(_registered_items)
		return true
	return false
