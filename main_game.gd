extends Node2D

@onready var score_label: Label = $HUD/ScorePanel/ScoreLabel
@onready var multiplier_label: Label = $HUD/Multiplier/MultiplierLabel

var LEVEL: int = 1
var SCORE: int = 0
var MULTIPLIER: int = 1

func _ready() -> void:
	setup_level()
	collected()
	LeverPulled()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func collected() -> void:
	# connect coins
	var coins = $LevelRoot.get_node_or_null("Coins")
	if coins:
		for coin in coins.get_children():
			coin.collected.connect(_increase_score)
			
func LeverPulled() -> void:
	var lever = $LevelRoot.get_node_or_null("Lever")

	if lever:
		lever.multiplier.connect(_increase_multiplier)
	else:
		print("Lever NOT found!")

func setup_level() -> void:
	
	var exit = $LevelRoot.get_node_or_null("Exit")
	if exit:
		exit.body_entered.connect(_on_exit_body_entered)
	# connect enemies
	var enemies = $LevelRoot.get_node_or_null("Enemies")
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)
			

func _on_exit_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		LEVEL += 1
		body.can_move = false


func _on_player_died(body):
	body.die()
	print("player killed")
	await get_tree().create_timer(1.0).timeout
	get_tree().reload_current_scene()

func _increase_multiplier() -> void:
	MULTIPLIER += 1
	print("increased")
	multiplier_label.text = "x %s" % MULTIPLIER
	
func _increase_score() -> void:
	print("Increase score called")
	SCORE += MULTIPLIER
	score_label.text = "SCORE: %s" % SCORE
	
	
