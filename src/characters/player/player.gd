extends CharacterBody2D

@export var WALK_SPEED : float = 300.0
@export var RUN_SPEED : float = 500.0

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var speed : float = WALK_SPEED
var direction : Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity = direction * speed
	move_and_slide()

func _input(event: InputEvent) -> void:
	direction = Input.get_vector("left", "right", "up", "down").normalized() # wasd, arrow keys
	
	if (event.is_action("left") || event.is_action("right")):
		if (direction.x > 0):
			animated_sprite_2d.flip_h = true
		elif (direction.x < 0):
			animated_sprite_2d.flip_h = false
	
	if (event.is_action_pressed("interact")): # E, space, lc, rc
		SignalBus.interact.emit()
