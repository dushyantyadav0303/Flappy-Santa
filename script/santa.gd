extends CharacterBody2D
signal died
const GRAVITY = 1500.0
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const FLAP_STRENGTH = -500.0
var started = false
var alive = true

func _physics_process(delta: float) -> void:
	if not alive:
		return
	if Input.is_action_just_pressed("jump "):
		velocity.y = FLAP_STRENGTH
		started = true
	if not started:
		return
	velocity.x = SPEED
	velocity.y += GRAVITY * delta
	move_and_slide()
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	
	if get_slide_collision_count() > 0:
		death()


func death() -> void:
	alive = false
	died.emit()
