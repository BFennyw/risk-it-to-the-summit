extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -800
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jumpsound: AudioStreamPlayer2D = $Jumpsound
var alive = true
var can_move = true
var climbing = false
@onready var death: AudioStreamPlayer2D = $Death



func _physics_process(delta: float) -> void:
	
	
	if !alive:
		return
		
	if velocity.x > 1 or velocity.x < -1:
		animated_sprite_2d.animation = "RunRight"
	else:
		animated_sprite_2d.animation = "Idle"
	
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated_sprite_2d.animation = "Jump"
		jumpsound.play()
	
	if can_move:
		# Handle jump
		if Input.is_action_just_pressed("Jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("Left", "Right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()
	
		if direction == 1:
			animated_sprite_2d.flip_h = false
		elif direction == -1:
			animated_sprite_2d.flip_h = true
		
		
		if climbing:
			velocity.y = 0
		
			if Input.is_action_pressed("Up"):
				velocity.y = -150
			elif Input.is_action_pressed("Down"):
				velocity.y = 150


func die() -> void:
	alive = false
	animated_sprite_2d.animation = "Dying"
	death.play()
	

	
