extends CharacterBody2D

@export var WALK_SPEED : float = 150.0
@export var RUN_SPEED : float = 500.0
@export var debug : bool = false

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var animation_tree: AnimationTree = $AnimationTree

var speed : float = WALK_SPEED
var direction : Vector2 = Vector2.ZERO
var movement_direction : Vector2 = Vector2(1,0) ## For animation Tree purposes


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	velocity = direction * speed
	move_and_slide()
	animation_controller()

func _input(event: InputEvent) -> void:
	direction = Input.get_vector("left", "right", "up", "down").normalized()
	
	if (event.is_action_pressed("interact")):
		SignalBus.interact.emit()

func animation_controller() -> void:
	var idle = !velocity
	if !idle:
		movement_direction = velocity.normalized()
		movement_direction.x = signf(movement_direction.x) # we just want the direction, not magnitude (pressing up and left made the value 0.7 which messed with blending)
	
	if debug:
		print("----------")
		print("idle: ", idle)
		print("direction: ", movement_direction)
		print("ap idle blend pos: ", animation_tree.get("parameters/Idle/blend_position"))
		print("ap walk blend pos: ", animation_tree.get("parameters/Walk/blend_position"))
	
	animation_tree.set("parameters/conditions/idle", idle)
	animation_tree.set("parameters/conditions/walk", !idle)
	
	if movement_direction.x != 0:
		animation_tree.set("parameters/Idle/blend_position", movement_direction.x)
		animation_tree.set("parameters/Walk/blend_position", movement_direction.x)
