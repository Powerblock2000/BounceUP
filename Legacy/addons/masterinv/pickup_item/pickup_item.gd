class_name ItemArea3D
extends Area3D

@export var item_id : int = -1

signal picked_up

func reset() -> void:
	process_mode = Node.PROCESS_MODE_INHERIT
	show()

func pickup() -> void:
	picked_up.emit()
	process_mode = Node.PROCESS_MODE_DISABLED
	hide()

func get_as_inv_item() -> InvItem:
	return InvItem.new(item_id, 1, 1)
