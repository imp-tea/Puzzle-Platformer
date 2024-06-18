extends SubViewport

@onready var display = %MiniMap
var last_frame
var first_frame = true
# Called when the node enters the scene tree for the first time.
func _ready():
	self.set_world_2d(get_viewport().get_world_2d())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	await RenderingServer.frame_post_draw
	if not first_frame:
		display.material.set_shader_parameter("last_frame", ImageTexture.create_from_image(last_frame))
		#display.material.set_shader_parameter("top_left_uv", Vector2(display.position.x/1200.0, display.position.y/600.0))
	last_frame = self.get_texture().get_image()
	display.material.set_shader_parameter("render", true)
	first_frame = false
