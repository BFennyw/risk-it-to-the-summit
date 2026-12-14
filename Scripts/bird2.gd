extends Area2D

const SPEED = 15
var DIRECTION = -1
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
signal player_died
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += DIRECTION * SPEED * delta

func _on_timer_timeout() -> void:
	DIRECTION *= -1
	animated_sprite_2d.flip_h = !animated_sprite_2d.flip_h


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and body.alive:
		emit_signal("player_died", body)
