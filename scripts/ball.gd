extends RigidBody2D

signal hit

@export var speed = 200
var screen_size

var ball_velocity = Vector2.ZERO
var max_speed = 500.0
var cool_down

var controls_locked = false
var stop_timer = 0.0



@export var impulse_strength := 100.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	linear_damp = 1.5
	contact_monitor = true
	max_contacts_reported = 10


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Countdown
	if controls_locked:
		stop_timer -= delta

		if stop_timer <= 0:
			controls_locked = false
		
		return # Ignore all controls while locked

	if Input.is_action_pressed("pace"):
		impulse_strength = 200.0
	else:
		impulse_strength = 100.0
	
	# Stop only if the body is moving
	if Input.is_action_just_pressed("stop"):
		if Input.is_action_just_pressed("stop"):
			if linear_velocity.length() > 10:
				linear_velocity = Vector2.ZERO
				controls_locked = true
				stop_timer = 0.2 # 60 seconds

	if Input.is_action_just_pressed("move_right"):
		apply_central_impulse(Vector2.RIGHT * impulse_strength)
	
	if Input.is_action_just_pressed("move_left"):
		apply_central_impulse(Vector2.LEFT * impulse_strength)
	
	if Input.is_action_just_pressed("move_up"):
		apply_central_impulse(Vector2.UP * impulse_strength)
	
	if Input.is_action_just_pressed("move_down"):
		apply_central_impulse(Vector2.DOWN * impulse_strength)


func _physics_process(delta: float) -> void:
	if linear_velocity.length() > max_speed:
		linear_velocity = linear_velocity.normalized() * max_speed
	# position = position.clamp(Vector2.ZERO, screen_size)

	update_animation()

func update_animation():
	if linear_velocity.length() < 10:
		$AnimatedSprite2D.play("idle")
		return
	
	if abs(linear_velocity.x) > abs(linear_velocity.y):
		if linear_velocity.x > 0:
			$AnimatedSprite2D.play("right")
		else:
			$AnimatedSprite2D.play("left")
	else:
		if linear_velocity.y > 0:
			$AnimatedSprite2D.play("down")
		else:
			$AnimatedSprite2D.play("up")


func _on_body_entered(body: Node) -> void:
	if body.is_in_group("defender"):
		hit.emit()
		print("Ball Hit")
