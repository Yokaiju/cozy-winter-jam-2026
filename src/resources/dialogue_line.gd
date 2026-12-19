# dialogue_line.gd
class_name DialogueLine
extends Resource

@export var id: String
@export var speaker: String
@export var text: String
@export var choices: Array[DialogueChoice] = []
@export var next_id: String = "" # Auto-advance to this line if no choices presnet
@export var condition: Array[String] = [] # Conditions that must be true to advance
@export var effects: Array[String] = [] # Special effects when this line plays (like rumbling or something)
