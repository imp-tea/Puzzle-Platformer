extends TextureRect
 
@onready var player = $"../Player"

var y_offset = -64
var t = 0
var start_y
# Called when the node enters the scene tree for the first time.
func _ready():
	start_y = position.y
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	t+=delta*4
	y_offset = sin(t)*16
	position.y = start_y + y_offset
