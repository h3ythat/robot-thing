extends Node2D

var itemType: Array =  ["red", "blue", "green"]
# Called when the node enters the scene tree for the first time.
func _ready():
	var choice = randi_range(itemType.size()-1, 0)
	match itemType[choice]:
		"red":
			var child = load("res://red.tscn").instantiate()
			child.scale = Vector2(.2, .2)
			self.add_child(child)
		"green":
			var child = load("res://green.tscn").instantiate()
			child.scale = Vector2(.2, .2)
			self.add_child(child)	
		"blue":
			var child = load("res://blue.tscn").instantiate()
			child.scale = Vector2(.2, .2)
			self.add_child(child)	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
