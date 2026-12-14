extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

signal multiplier
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		audio_stream_player_2d.play()
		animated_sprite_2d.animation = "Moving"
		multiplier.emit()
		call_deferred("_collision_disable")
	
func _collision_disable() -> void:
	collision_shape_2d.disabled = true
