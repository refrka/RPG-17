class_name Entity extends PhysicsBody3D


@export var def: EntityDef

@export var component_root: Node


var component_registry: Dictionary[Script, Component]



var initialized:= false

var active:= false



func _ready() -> void:

	for component in component_root.get_children():

		component_registry[component.get_script()] = component




func initialize() -> bool:

	if initialized:

		return false

	initialized = true

	for component in component_registry.values():

		component.initialize(self)

	return true





func activate() -> bool:

	if active:

		return false

	active = true

	component_registry.values().map(func(c): c.activate())

	return true



func deactivate() -> bool:

	if not active:

		return false

	active = false

	component_registry.values().map(func(c): c.deactivate())

	return true