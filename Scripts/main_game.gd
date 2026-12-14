
extends Node2D

@onready var score_label: Label = $HUD/ScorePanel/ScoreLabel
@onready var multiplier_label: Label = $HUD/MultiplierPanel/MultiplierLabel
@onready var multiplier_panel: Panel = $HUD/MultiplierPanel

var original_style: StyleBoxFlat
var transitioning: bool = false

var MULTIPLIER: int = 1

var SCORE: int = 0
var LEVEL_START_SCORE: int = 0


@onready var transition: ColorRect = $HUD/Transition



func fade_in() -> void:
	var tween = create_tween()
	tween.tween_property(
		transition.material,
		"shader_parameter/amount",
		1.0,
		0.9
	)
	await tween.finished


func fade_out() -> void:
	var tween = create_tween()
	tween.tween_property(
		transition.material,
		"shader_parameter/amount",
		0.0,
		0.9
	)
	await tween.finished


func add_score(amount: int) -> void:
	SCORE += amount
	print("Current score: ", SCORE)


func save_level_start_score() -> void:
	LEVEL_START_SCORE = SCORE


func reset_to_level_start() -> void:
	SCORE = LEVEL_START_SCORE

func _ready() -> void:
	original_style = multiplier_panel.get_theme_stylebox("panel").duplicate()

	ScoreManager.save_level_start_score()
	score_label.text = "SCORE: %s" % ScoreManager.SCORE
	multiplier_label.text = "x %s" % MULTIPLIER
	fade_in()
	setup_level()


func setup_level() -> void:
	var level_root = get_node_or_null("LevelRoot")

	if level_root == null:
		push_error("LevelRoot not found!")
		return

	var exit = level_root.get_node_or_null("Exit")
	if exit:
		exit.body_entered.connect(_on_exit_body_entered)

	var coins = level_root.get_node_or_null("Coins")
	if coins:
		for coin in coins.get_children():
			if coin.has_signal("collected"):
				coin.collected.connect(_increase_score)

	var levers = level_root.get_node_or_null("Levers")
	if levers:
		var lever = levers.get_node_or_null("Lever")
		if lever and lever.has_signal("multiplier"):
			lever.multiplier.connect(_increase_multiplier)

	var enemies = level_root.get_node_or_null("Enemies")
	if enemies:
		for enemy in enemies.get_children():
			if enemy.has_signal("player_died"):
				enemy.player_died.connect(_on_player_died)

	var spikes = level_root.get_node_or_null("Spikes")
	if spikes:
		for spike in spikes.get_children():
			if spike.has_signal("player_died"):
				spike.player_died.connect(_on_player_died)


func _on_exit_body_entered(body: Node2D) -> void:
	if body.name != "Player" or transitioning:
		return

	transitioning = true
	body.can_move = false

	var current_level_name = scene_file_path.get_file().get_basename()
	var current_level_number = current_level_name.trim_prefix("Level").to_int()

	var next_level_number = current_level_number + 1
	var next_level_path = "res://Scenes/Level%s.tscn" % next_level_number

	if ResourceLoader.exists(next_level_path):
		await fade_out()
		get_tree().change_scene_to_file(next_level_path)
	else:
		return



func _on_player_died(body: Node2D) -> void:
	body.die()

	await get_tree().create_timer(1.0).timeout
	await fade_out()
	await get_tree().create_timer(0.5).timeout
	ScoreManager.reset_to_level_start()

	get_tree().reload_current_scene()



func _increase_multiplier() -> void:
	MULTIPLIER += 1

	multiplier_label.text = "x %s" % MULTIPLIER

	change_colour()


func _increase_score() -> void:
	ScoreManager.add_score(MULTIPLIER)

	score_label.text = "SCORE: %s" % ScoreManager.SCORE


func change_colour() -> void:
	var style = multiplier_panel.get_theme_stylebox("panel")

	style.bg_color = Color.SEA_GREEN
	await get_tree().create_timer(0.3).timeout
	style.bg_color = Color.REBECCA_PURPLE
	await get_tree().create_timer(0.3).timeout
	style.bg_color = Color.SEA_GREEN

	restore_colour()


func restore_colour() -> void:
	multiplier_panel.add_theme_stylebox_override("panel", original_style)
