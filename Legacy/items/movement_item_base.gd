class_name MovementItemBase
extends Item

@export var input : StringName = ""

func get_ground_speed(movement : PBMovementComponent, modifier : MovementModifier, defualt_speed : float) -> float:
	return defualt_speed

func _item_triggered(movement : PBMovementComponent, modifier : MovementItemParser, item_component : ItemComponent) -> void:
	item_component.inventory.remove_item(id)
