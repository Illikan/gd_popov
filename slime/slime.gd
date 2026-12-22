extends StaticBody2D

var squashed = false

func squash() -> void:
	if squashed:
		return
	squashed = true
	$ColorRect.scale.y = 0.25
	# Отключаем коллизию
	$CollisionShape2D.set_deferred("disabled", true)
