extends CharacterBody2D


const SPEED = 120.0
var last_direction := "down"

@onready var sprite := $AnimatedSprite2D

func _physics_process(delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_vector("A", "D", "W", "S")
	
	velocity = direction * SPEED
	var next_position = global_position + velocity * delta
	
	if $MovementComponent.can_walk(next_position, Vector2(0, 4)):
		move_and_slide()
	else:
		velocity = Vector2.ZERO
	
	update_animation(direction)

func update_animation(direction):
	
	var anim: String
	
	if direction != Vector2.ZERO:
		if abs(direction.x) > abs(direction.y):
			last_direction = "right" if direction.x > 0 else "left"
		else:
			last_direction = "down" if direction.y > 0 else "up"

		anim = "walk_" + last_direction
	else:
		anim = "idle_" + last_direction
		
	if sprite.animation != anim:
		sprite.play(anim)
