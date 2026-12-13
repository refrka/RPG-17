extends Node


@export var launch_mode: Game.LaunchMode

@export var input_configs: Array[InputConfig]

@export var scene_root: Node3D




func _ready() -> void:

	Inputs.input_configs.assign(input_configs)

	Game.change_state(Game.GameState.ACTIVE)

	for entity in scene_root.get_children():

		entity.initialize()

		entity.activate()