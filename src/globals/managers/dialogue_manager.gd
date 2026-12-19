extends Node


signal line_displayed(line: DialogueLine)
signal dialogue_started(data: DialogueData)
signal choices_presented(choices: Array[DialogueChoice])
signal dialogue_ended

var current_data: DialogueData
var current_line: DialogueLine
var is_active: bool = false

func start_dialogue(data: DialogueData) -> void:
	current_data = data
	is_active = true
	dialogue_started.emit(data)
	_show_line(data.start_id)

func _show_line(line_id: String) -> void:
	current_line = current_data.get_line(line_id)
	if current_line == null:
		end_dialogue()
		return

func advance() -> void:
	pass

func select_choice(choice: DialogueChoice) -> void:
	pass

func end_dialogue() -> void:
	is_active = false
