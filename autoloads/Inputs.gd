extends Node




var input_configs: Array[InputConfig]


var current_input_config: InputConfig

var enabled_actions:= []

var disabled_actions:= []




func _ready() -> void:

	Game.game_state_changed.connect(_on_game_state_changed)





func get_allowed_actions() -> Array:

	return current_input_config.allowed_actions + enabled_actions




func is_action_allowed(action: StringName) -> bool:

	if disabled_actions.has(action):

		return false

	if enabled_actions.has(action) or current_input_config.allowed_actions.has(action):

		return true
		
	return false





func _input(event: InputEvent) -> void:

	if event is InputEventKey:

		if get_viewport().gui_get_focus_owner() is LineEdit:

			return

		for action in get_allowed_actions():

			var events = InputMap.action_get_events(action)
			
			for _event in events:

				if _event is InputEventKey and _event.physical_keycode == event.physical_keycode:

					print(action)

					return
		
		get_viewport().set_input_as_handled()
	


func _on_game_state_changed(state: Game.GameState) -> void:

	for config in input_configs:

		if config.game_state == state:

			current_input_config = config

	



