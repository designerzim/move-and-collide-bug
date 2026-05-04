extends RigidBody2D

@export var speed = 600
var velocity = Vector2.DOWN
var screen_size
signal hit
var paddle_hit

func _ready() -> void:
	screen_size = get_viewport_rect().size

func _process(delta: float) -> void:
	position += velocity * delta * speed
	
	if position.y < 0 or position.y > screen_size.y:
		velocity = velocity.reflect(Vector2.RIGHT)

	var collision = move_and_collide(velocity)
	if collision:
		print(collision)
		print("collion wasn't null!")
	if paddle_hit:
		print("boop")
		print(collision, " <- always null")
		paddle_hit = false
		

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func hit_paddle(transform):
	paddle_hit = true
	# enable this to have the block bounce off the player bar
	#velocity = velocity.reflect(Vector2.LEFT)
	
	

func _on_player_body_entered(body: Node2D) -> void:
	print("boop") # Replace with function body.
