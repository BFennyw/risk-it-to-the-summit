extends Node2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D

func _ready():
	dissolve_loop()

func dissolve_loop():
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(sprite, "modulate:a", 0.0, 1.0)
	tween.tween_callback(func(): collision.set_deferred("disabled", true))
	tween.tween_interval(1.0)
	tween.tween_callback(func(): collision.set_deferred("disabled", false))
	tween.tween_property(sprite, "modulate:a", 1.0, 1.0)
	tween.tween_interval(1.0)
