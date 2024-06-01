extends CharacterBody2D


const SPEED = 2000.0
const MAXSPEED = 300.0
const JUMP_VELOCITY = -400.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var double_jump = true
var airborne = 0.0
var just_hit_wall = false
var wall_timer = 0.0
var has_grabbed_wall = false

@onready var animation = $AnimatedSprite2D

func _ready():
	animation.play("idle")
	
func _process(delta):
	var dx = position.x - round(position.x)
	var dy = position.y - round(position.y)
	#animation.position = Vector2(dx*-1, dy*-1)

func _physics_process(delta):
	var on_floor = is_on_floor()
	var on_wall = is_on_wall()
	var on_wall_only = is_on_wall_only()
	var wall_normal = get_wall_normal()
		
	if not on_floor:
		airborne += delta
		if velocity.y >= 0 and is_grabbing_wall() and not has_grabbed_wall:
			wall_timer = 0.4
			animation.play("wall_jump")
			has_grabbed_wall = true
			double_jump = true
	else:
		airborne = 0.0
	
	# Add the gravity.
	if not on_floor:
		var mod = 1
		if on_wall_only:
			airborne = 0
			if wall_timer > 0:
				wall_timer -= delta
				velocity = Vector2.ZERO
				mod = 0
			elif velocity.y >= 0 and is_grabbing_wall():
				mod = 0.25
				animation.play("wall_jump")
		velocity.y += gravity * mod * delta
		if not on_wall and airborne > 0.1 and velocity.y > 0:
			animation.play("fall")
	else:
		double_jump = true
		has_grabbed_wall = false
		if abs(velocity.x) > 1:
			animation.play("run")
		else:
			animation.play("idle")
		

	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		if on_floor:
			velocity.y = JUMP_VELOCITY
			animation.play("jump")
		elif double_jump:
			double_jump = false
			velocity.y = JUMP_VELOCITY
			animation.play("double_jump")
			wall_timer = 0.0
	
	
	if Input.is_action_just_pressed("move_left"):
		animation.flip_h = true
		if on_wall_only and wall_normal.x < -0.5 and animation.animation == "wall_jump":
			velocity = Vector2(MAXSPEED*-.707, JUMP_VELOCITY*0.707)
			has_grabbed_wall = false
			animation.play("jump")
	elif Input.is_action_just_pressed("move_right"):
		animation.flip_h = false
		if on_wall_only and wall_normal.x > 0.5 and animation.animation == "wall_jump":
			velocity = Vector2(MAXSPEED*.707, JUMP_VELOCITY*0.707)
			has_grabbed_wall = false
			animation.play("jump")
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("move_left", "move_right")
	if direction and not on_wall_only:
		var mod = 1.0
		if not on_floor:
			mod = 0.25
		velocity.x += direction * SPEED * mod * delta
		velocity.x = clamp(velocity.x, MAXSPEED*-1, MAXSPEED)
	else:
		var mod = 0
		if airborne > 0:
			mod = 1000
		velocity.x = move_toward(velocity.x, 0, SPEED/(100+mod))
	move_and_slide()
	if animation.animation == "wall_jump":
		animation.position.x = -3 if animation.flip_h else 3
	else:
		animation.position.x = 0
	if velocity.x > 1:
		animation.flip_h = false
	elif velocity.x < -1:
		animation.flip_h = true
		
func is_grabbing_wall():
	if is_on_wall_only():
		if (Input.is_action_pressed("move_right") and get_wall_normal().x <= 0) or (Input.is_action_pressed("move_left") and get_wall_normal().x > 0):
			return true
	return false
