extends Node

signal game_state_changed(new_state: GameState)

enum LaunchMode {

	NORMAL,

	DEBUG,

}

enum GameState {

	MAIN_MENU,

	ACTIVE,

	PAUSED,

}



var game_state: GameState




func change_state(new_state: GameState) -> void:

	if game_state != new_state:

		game_state = new_state

		game_state_changed.emit(game_state)