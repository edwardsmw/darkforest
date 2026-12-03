@tool
extends EditorScript

func _run():
	var packed_tree = load("res://tree.tscn")
	
	for node in EditorInterface.get_edited_scene_root().find_children("", "Marker2D"):
		var tree = packed_tree.instantiate()
		tree.global_position = Vector3(node.position.x, 200, node.position.y)
		tree.scale = Vector3(3, 3, 3)
		EditorInterface.get_edited_scene_root().add_child(tree)
		tree.owner = EditorInterface.get_edited_scene_root()
		
