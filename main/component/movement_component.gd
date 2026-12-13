class_name MovementComponent extends Component



const JUMP_VELOCITY = 4.5



enum MovementMode {

	NAV,

	INPUT,

	DIR,

}


@export var mode: MovementMode



var move_left_pressed:= false

var move_right_pressed:= false

var move_up_pressed:= false

var move_down_pressed:= false

var jump_pressed:= false






func apply_velocity(velocity: Vector3, delta: float) -> void:

	velocity = apply_gravity(velocity, delta)

	entity.velocity = velocity

	entity.move_and_slide()




func apply_gravity(velocity: Vector3, delta: float) -> Vector3:

	if jump_pressed:

		return velocity

	if not entity.is_on_floor():

		velocity += entity.get_gravity()
	
	return velocity



func apply_jump(velocity: Vector3, delta: float) -> void:

	pass





func get_move_velocity(delta: float) -> Vector3:

	var move_velocity = Vector3.ZERO

	match mode:

		MovementMode.INPUT:

			move_velocity = get_input_dir() * get_move_speed() * delta

	return move_velocity
			



func get_input_dir() -> Vector3:

	var input_dir:= Vector3.ZERO

	if move_left_pressed:

		input_dir += Vector3.LEFT

	if move_right_pressed:

		input_dir += Vector3.RIGHT

	if move_up_pressed:

		input_dir += Vector3.FORWARD

	if move_down_pressed:

		input_dir += Vector3.BACK

	return input_dir.normalized()



func get_move_speed() -> float:

	return entity.def.move_speed




func _physics_process(delta: float) -> void:

	if not active:

		return

	var move_velocity = get_move_velocity(delta)

	apply_velocity(move_velocity, delta)




func _unhandled_input(event: InputEvent) -> void:

	if not entity is Player:

		return

	if event.is_action("move_left"):

		move_left_pressed = event.is_pressed()

	if event.is_action("move_right"):

		move_right_pressed = event.is_pressed()

	if event.is_action("move_up"):

		move_up_pressed = event.is_pressed()

	if event.is_action("move_down"):

		move_down_pressed = event.is_pressed()

	if event.is_action("jump"):

		jump_pressed = event.is_pressed()