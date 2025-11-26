extends Area2D
@export var accepted_item_type: String

# Called when the node enters the scene tree for the first time.
func _ready():
	self.body_entered.connect(sheesh_kebabs)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass



func sheesh_kebabs(body: Node2D):
	if(body.is_in_group(accepted_item_type)):
		print("YIPPIEEEE")
		Globals.score += 1
