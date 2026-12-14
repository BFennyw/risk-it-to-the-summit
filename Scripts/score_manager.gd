
extends Node

var SCORE: int = 0
var LEVEL_START_SCORE: int = 0


func add_score(amount: int) -> void:
	SCORE += amount
	print("Current score: ", SCORE)


func save_level_start_score() -> void:
	LEVEL_START_SCORE = SCORE


func reset_to_level_start() -> void:
	SCORE = LEVEL_START_SCORE
