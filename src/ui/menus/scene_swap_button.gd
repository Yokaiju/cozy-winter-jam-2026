extends Button

class_name SceneButton

@export_file("*.tscn") var scene : String

func _on_pressed() -> void:
	if (scene):
		get_tree().change_scene_to_file(scene)
