extends Node2D

const SPEED = 60

var direction = 1

@onready var ray_cast_right = $RayCastRight
@onready var ray_cast_left = $RayCastLeft
@onready var animated_sprite = $AnimatedSprite2D

func _process(delta):
	if ray_cast_right.is_colliding() or ray_cast_left.is_colliding():
		direction *= -1
	animated_sprite.flip_h = direction < 0
	position.x += direction * SPEED * delta
