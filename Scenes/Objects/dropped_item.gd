extends Area2D

func _ready() -> void:
	_animate()

func _animate() -> void:
	var tween := create_tween().set_loops()
	tween.tween_property($Sprite2D, "position:y", -3.0, 0.8) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property($Sprite2D, "position:y", 0.0, 0.8) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	print("gained item")
	queue_free()
