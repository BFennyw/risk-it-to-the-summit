extends Area2D

func _ready():
	pass

func _on_body_entered(body):
	if body.name == "Player":
		body.climbing = true

func _on_body_exited(body):
	if body.name == "Player":
		body.climbing = false
