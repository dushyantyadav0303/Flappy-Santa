extends CharacterBody2D
signal died
const GRAVITY = 1500.0
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const FLAP_STRENGTH = -500.0
var started = false
var alive = true

func _on_ready() -> void:
	$"../ui/CanvasLayer/menu".hide()
	$"../ui/CanvasLayer/play".show()
	$"../ui/CanvasLayer/pause".hide()
	$"../ui/CanvasLayer/exit".hide()
	$"../ui/CanvasLayer/restart".hide()
	get_tree().paused = true
	




func _physics_process(delta: float) -> void:
	if not alive:
		return
	if Input.is_action_just_pressed("jump "):
		velocity.y = FLAP_STRENGTH
		started = true
	if not started:
		return
	velocity.x = 0
	velocity.y += GRAVITY * delta
	move_and_slide()
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	
	if get_slide_collision_count() > 0:
		death()
		get_tree().reload_current_scene()


func death() -> void:
	alive = false
	died.emit()


func _on_play_pressed() -> void:
	get_tree().paused = false
	velocity.y = 0
	started = true
	$Sprite2D.play("default")
	$"../ui/CanvasLayer/menu".hide()
	$"../ui/CanvasLayer/play".hide()
	$"../ui/CanvasLayer/pause".show()

func _on_pause_pressed() -> void:
	get_tree().paused = true
	$"../ui/CanvasLayer/menu".show()
	$"../ui/CanvasLayer/pause".hide()
	$"../ui/CanvasLayer/exit".show()
	$"../ui/CanvasLayer/restart".show()
	
	


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_exit_pressed() -> void:
	get_tree().paused = false
	$"../ui/CanvasLayer/menu".hide()
	$"../ui/CanvasLayer/pause".show()
	$"../ui/CanvasLayer/exit".hide()
	$"../ui/CanvasLayer/restart".hide()
