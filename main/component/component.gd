class_name Component extends Node




var entity: Entity

var active:= false








func initialize(_entity: Entity) -> void:

	entity = _entity





func activate() -> void:

	active = true




func deactivate() -> void:

	active = false