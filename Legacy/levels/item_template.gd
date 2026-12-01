extends ItemArea3D

@onready var sprite_3d: Sprite3D = $Sprite3D
@export var load_on_ready : bool = false

func _ready() -> void:
	if load_on_ready:
		await get_tree().process_frame
		update_visuals()

func update_visuals() -> void:
	sprite_3d.texture = load(InvItem.new(item_id).get_item().item_icon_uid)
