extends Node2D

class_name Interactable

# Overrideable
func interact() -> void:
	print("Player interacted with " + name)

func _on_area_2d_body_entered(body: Node2D) -> void:
	print(name + ": " + body.name + " entered range!")
	if (body.name == "Player"):
		SignalBus.interact.connect(interact)

func _on_area_2d_body_exited(body: Node2D) -> void:
	if (body.name == "Player"):
		SignalBus.interact.disconnect(interact)
