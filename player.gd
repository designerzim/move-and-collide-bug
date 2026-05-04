extends Area2D

@export var speed = 400 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.
signal hit

@onready var polygon_2d = $Polygon2D
@onready var collision_polygon_2d = $CollisionPolygon2D

func _ready() -> void:
	screen_size = get_viewport_rect().size
	collision_polygon_2d.polygon = polygon_2d.polygon


func _on_body_entered(body: Node) -> void:
	hit.emit()
	print(body, " entered ", polygon_2d)
	body.hit_paddle(polygon_2d)
	

func start(pos):
	position = pos
	show()
	$CollisionPolygon2D.disabled = false


func _on_block_body_entered(body: Node) -> void:
	print("beep") # Replace with function body.
