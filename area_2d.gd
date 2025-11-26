extends Area2D
@export var grabbed = false
@export var holding_obj: RigidBody2D

@export var arduiNode: ButtonTest
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	Globals.x_Value = arduiNode.xValue
	Globals.y_Value = arduiNode.yValue
	if(Input.is_action_just_pressed("grab") && holding_obj != null && !grabbed):
		#holding_obj.freeze = true
		#holding_obj.set_physics_process(false)
		grabbed = true
		
	elif(Input.is_action_just_pressed("grab") && holding_obj != null && grabbed):
		#holding_obj.get_parent().position = holding_obj.position
		#holding_obj.position = $Node2D.global_position
		#holding_obj.freeze = false
		#holding_obj.set_physics_process(true)
		
		holding_obj.add_collision_exception_with(get_tree().current_scene.get_node("conveyor"))
		grabbed = false
		holding_obj.remove_from_group("item")
		holding_obj = null
		
	if(grabbed && holding_obj != null):
		PhysicsServer2D.body_set_state(holding_obj.get_rid(), PhysicsServer2D.BODY_STATE_TRANSFORM, Transform2D.IDENTITY.translated($Node2D.global_position))
		PhysicsServer2D.body_set_state(holding_obj.get_rid(), PhysicsServer2D.BODY_STATE_LINEAR_VELOCITY, Vector2.ZERO)
		PhysicsServer2D.body_set_state(holding_obj.get_rid(), PhysicsServer2D.BODY_STATE_ANGULAR_VELOCITY, 0.0)
		
	if get_overlapping_bodies() == [] && !grabbed:
		holding_obj = null
	
	
		


func _on_body_entered(body: Node2D):
	if(body.is_in_group("item") && !grabbed):
		holding_obj = body
		
