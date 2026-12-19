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
	
	# Play sfx
	for effect in current_line.effects:
		_execute_effect(effect)
	
	# Filter choices by conditions
	var valid_choices: Array[DialogueChoice] = []
	for choice in current_line.choices:
		if _check_conditions(choice.condition):
			valid_choices.append(choice)
	
	if valid_choices.size() > 0:
		line_displayed.emit(current_line)
		choices_presented.emit(current_line)
	else:
		line_displayed.emit(current_line)

func advance() -> void:
	if current_line and current_line.next_id != "":
		_show_line(current_line.next_id)
	else:
		end_dialogue()

func select_choice(choice: DialogueChoice) -> void:
	_show_line(choice.next_id)

func end_dialogue() -> void:
	is_active = false
	current_data = null
	current_line = null
	dialogue_ended.emit()

func _check_conditions(conditions: Array[String]) -> bool:
	for condition in conditions:
		if not _evaluate_conditions(condition):
			return false
	return true
	
func _evaluate_conditions(condition: String) -> bool: 
	var parts := condition.split(":")
	match parts[0]:
		#"has_item":
		#	return PlayerData.has_item(parts[1])
		#"quest_complete":
		#	return QuestManager.is_complete(parts[1])
		#"quest_active":
		#	return QuestManager.is_active(parts[1])
		#"flag":
		#	return PlayerData.has_flag(parts[1])
		_:
			push_warning("Unknown conditions: " + condition)
			return true

func _execute_effect(effect: String) -> void:
	var parts := effect.split(":")
	match parts[0]:
		#"give_item":
		#	
		#"start_quest":
		#	
		#"set_flag":
		#	
		#"give_xp":
		#	
		_:
			push_warning("Unknown conditions: " + effect)
