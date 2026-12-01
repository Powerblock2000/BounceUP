class_name ItemDisplayInv
extends PanelContainer

@onready var item_name: Label = $MarginContainer/HBoxContainer/ItemName
@onready var item_icon: TextureRect = $MarginContainer/HBoxContainer/ItemIcon
@onready var item_count: Label = $MarginContainer/HBoxContainer/ItemIcon/ItemCount

const EMPTY_SLOT_152X = preload("uid://qjj00nxdr7mc")

var count : int = 1:
	set(_count):
		count = _count
		_set_count()

var item : Item = null:
	set(_item):
		item = _item
		_set_item()

func _set_count() -> void:
	if count > 1:
		item_count.text = str(count)
		item_count.show()
	else:
		item_count.hide()

func _set_item() -> void:
	if item == null:
		item_name.text = "Empty"
		item_icon.texture = EMPTY_SLOT_152X
		count = 0
	
	_set_count()
	
	if item == null: return
	
	item_name.text = item.display_name
	item_icon.texture = load(item.item_icon_uid)
