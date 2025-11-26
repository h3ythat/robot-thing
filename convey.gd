extends Area2D
@export var speed: float = 1.0
var objects_array: Array[Node2D] = []
var objects_speed: Array[float] = []

# Called when the node enters the scene tree for the first time.
func _ready():
	body_entered.connect(obj_entered)
	body_exited.connect(obj_exited)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	set_physics_process(false)
	for i in objects_array.size():
		if objects_array[i].is_on_floor() and objects_speed[i] != speed:
			objects_array[i].convey_velocity += speed
			objects_speed[i] = speed
		elif !objects_array[i].is_on_floor() and objects_speed[i] != speed:
			objects_array[i].convey_velocity -= speed
			objects_speed[i] = 0
func obj_entered(object: Node2D):
	if "convey_velocity" in object:
		objects_array.append(object)
		objects_speed.append(0.0)
	if !objects_array.is_empty():
		set_physics_process(false)
func obj_exited():
	pass
