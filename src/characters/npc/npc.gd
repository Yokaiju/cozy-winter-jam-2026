extends CharacterBody2D

class_name NPC

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var player : CharacterBody2D

@export var is_facing_right_by_default : bool = true
@export var dialogue: DialogueData

# Overrideable
func interact() -> void:
	print("Player interacted with " + name)
	
	print("Dialogue test... ")
	print("no test yet")
	

func _process(delta: float) -> void:
	if (player):
		if (global_position.x - player.global_position.x < 0):
			if (is_facing_right_by_default):
				animated_sprite_2d.flip_h = false
			else:
				animated_sprite_2d.flip_h = true
		else:
			if (is_facing_right_by_default):
				animated_sprite_2d.flip_h = true
			else:
				animated_sprite_2d.flip_h = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	print(name + ": " + body.name + " entered range!")
	if (body.name == "Player"):
		if (body is CharacterBody2D):
			player = body
		SignalBus.interact.connect(interact)

func _on_area_2d_body_exited(body: Node2D) -> void:
	if (body.name == "Player"):
		SignalBus.interact.disconnect(interact)
		player = null
