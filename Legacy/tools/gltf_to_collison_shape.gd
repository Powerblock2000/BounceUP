@tool
extends EditorScenePostImport

func _post_import(scene: Node) -> Object:
	_add_collisions_recursive(scene, scene)
	return scene

func _add_collisions_recursive(node : Node, scene_root : Node) -> void:
	if node is MeshInstance3D and (node as MeshInstance3D).mesh:
		var has_static_body : bool = false
		for c in node.get_children():
			if c is StaticBody3D:
				has_static_body = true
				break
		
		if not has_static_body:
			var static_body : StaticBody3D = StaticBody3D.new()
			static_body.name = "%s_static_body" % node.name 
			node.add_child(static_body)
			static_body.owner = scene_root
			
			var shape = (node as MeshInstance3D).mesh.create_convex_shape(true, true)
			if shape:
				var collision_shape : CollisionShape3D = CollisionShape3D.new()
				collision_shape.shape = shape
				
				static_body.add_child(collision_shape)
				collision_shape.owner = scene_root
				
				print("added body")
	
	for child in node.get_children():
		_add_collisions_recursive(child, scene_root)
