extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_timer_timeout():
	var new_item = load("res://node_2d.tscn").instantiate()
	new_item.global_position = global_position
	get_parent().add_child(new_item)
	$Timer.start(5)
