extends Node

var score = 0

@onready var score_label = $ScoreLabel

func add_score(points):
    score += points
    score_label.text = "You collected %d coins." % score