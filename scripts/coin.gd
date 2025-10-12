extends Area2D

@onready var game_manager = %GameManager

func _on_body_entered(_body: Node2D):
	game_manager.add_score(1)
	queue_free()
