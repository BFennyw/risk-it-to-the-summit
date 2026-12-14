extends CharacterBody2D

const SPEED = 40
var DIRECTION = 1
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += DIRECTION * SPEED * delta

func _on_timer_timeout() -> void:
	DIRECTION *= -1
	print("Timer ended")
	animated_sprite_2d.flip_h = !animated_sprite_2d.flip_h
