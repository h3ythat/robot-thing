extends RigidBody2D
@export var convey_velocity: float = 0.0
var new_position = Vector2.ZERO

	
	
func _ready():
	pass # Replace with function body.

func tp_pos(pos: Vector2):
	new_position = pos
	global_position = pos


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var newVect = Vector2(convey_velocity, 0)
	apply_impulse(newVect)
