extends CharacterBody2D

var speed: float = 30.0
var direction: Vector2 = Vector2.ZERO
var can_walk_offset := Vector2(0, 8)

@onready var sprite := $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$IdleTimer.start(randf_range(2.0, 3.0))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	velocity = direction * speed
	var next_position = global_position + velocity * delta
	
	if $MovementComponent.can_walk(next_position, can_walk_offset):
		move_and_slide()
	else:
		velocity = Vector2.ZERO
		
	update_animation()

func update_animation():
	if velocity.length() > 0:
		sprite.play("walk")
	else:
		sprite.play("idle")
		
	if direction.x != 0:
		sprite.flip_h = direction.x < 0

func _on_walk_timer_timeout() -> void:
	$WalkTimer.stop()
	direction = Vector2.ZERO
	$IdleTimer.start(randf_range(2.0, 3.0))


func _on_idle_timer_timeout() -> void:
	$IdleTimer.stop()
	pick_random_direction()
	$WalkTimer.start(randf_range(1.0, 2.0))

func pick_random_direction() -> void:
	# Includes Vector2.ZERO so the NPC occasionally stops and idles
	var directions = [
		Vector2.UP,
		Vector2.DOWN,
		Vector2.LEFT,
		Vector2.RIGHT,
		Vector2(-1, -1).normalized(),  # Top-left
		Vector2(1, -1).normalized(),   # Top-right
		Vector2(-1, 1).normalized(),   # Bottom-left
		Vector2(1, 1).normalized(),    # Bottom-right
	]
	
	directions.shuffle()
	
	for dir in directions:
		var test_pos = global_position + dir * speed
		
		if $MovementComponent.can_walk(test_pos, can_walk_offset):
			direction = dir
			return
			
	direction = Vector2.ZERO
