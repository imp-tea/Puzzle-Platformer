extends Camera2D

@onready var player = $"../Player"
var zoom_in_timer = 0.0
var zoom_out_timer = 0.5
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position = player.position
	var zoom_target = floor( 3 - (player.velocity.length()/1000))
	
	if zoom.x < zoom_target:
		zoom_in_timer+=delta
		zoom_out_timer = 0.0
	elif zoom.x > zoom_target:
		zoom_out_timer += delta
		zoom_in_timer = 0.0
	else:
		zoom_out_timer = 0.0
		zoom_in_timer = 0.0
	
	#if zoom_out_timer > 0.5:
		#zoom = zoom.lerp(Vector2(zoom_target, zoom_target), 0.05)
	#elif zoom_in_timer > 0.5:
		#zoom = zoom.lerp(Vector2(zoom_target, zoom_target), 0.05)
	
	
