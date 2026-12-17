extends CharacterBody2D


func _physics_process(delta: float) -> void:
	velocity.x = -450.0
	move_and_slide()




func _on_top_body_entered(body: Node2D) -> void:
	if body.is_in_group("santa"):
		get_tree().reload_current_scene()


func _on_bottom_body_entered(body: Node2D) -> void:
	if body.is_in_group("santa"):
		get_tree().reload_current_scene()


func _on_score_body_entered(body: Node2D) -> void:
	print(body)
	if body.is_in_group("santa"):
		print("+1 coin")
