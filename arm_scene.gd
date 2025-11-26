extends Node2D
@export var dir_vect: Vector2
@export var current_arm_selected: Node2D
@export var the_arm: Array[Node2D] = []
@export var speed = 0.05
@export var int_arm_order = 0
var is_odd = -1
@export var arduino_enabled: bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(int_arm_order % 2 == 0):
		is_odd = -1
	else:
		is_odd = 1
		
	
	speed = 0.05 + int_arm_order/1.8
	current_arm_selected.set_material(load("res://selected_interactable.tres"))
	var x_direction
	var y_direction
	if(!arduino_enabled):
		x_direction = Input.get_axis("right", "left")
		y_direction = Input.get_axis("up", "down")
	else:
		x_direction = Globals.x_Value
		y_direction = Globals.y_Value
	dir_vect = Vector2( y_direction, x_direction).normalized()
	var new_rotation = atan2(0 + dir_vect.y, 0 + dir_vect.x)
	if(int_arm_order != 0):
		new_rotation = new_rotation - current_arm_selected.get_parent().rotation
	else:
		pass
	if x_direction || y_direction:
		current_arm_selected.rotation = rotate_toward(current_arm_selected.rotation, new_rotation, speed)
		print("what, Help me")
		#look_at(position+dir_vect.normalized())
	if(Input.is_action_just_pressed("arm_toggle")):
		print("yeye")
		if(int_arm_order == the_arm.size()-1):
			int_arm_order = 0
			current_arm_selected.set_material(load("res://unselected_interactable.tres"))
			current_arm_selected = the_arm[int_arm_order]
		else:
			if(int_arm_order < the_arm.size()-1):
				int_arm_order+=1
				current_arm_selected.set_material(load("res://unselected_interactable.tres"))
				current_arm_selected = the_arm[int_arm_order]
	
		


func _on_area_2d_body_entered(body):
	pass # Replace with function body.
