extends Sprite2D
@onready var vp = $"../ViewportA"
@onready var player = $"../Player"
var t = 0;
# Called when the node enters the scene tree for the first time.
func _ready():
	#var offset = Vector2(0.0, 0.0)
	#scale = Vector2(vp.size.x-offset.x, vp.size.y-offset.y) / 64.0
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	t+=delta
	#position = player.position
	pass
