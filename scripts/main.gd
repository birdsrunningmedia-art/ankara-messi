extends Node


@export var defender_scene: PackedScene

var score
var lives

var highscore

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass


func _on_ball_hit() -> void:
	print("Ball Hit")

func _on_defender_timer_timeout() -> void:
	# Create a new instance of the Mob Scene
	pass

func _on_score_timer_timeout() -> void:
	score += 1

func _on_start_timer_timeout() -> void:
	$ScoreTimer.start()
	$DefenderTimer.start()
