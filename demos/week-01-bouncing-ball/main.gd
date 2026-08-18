extends Node2D
@export var speed: float = 300.0

var velocity: Vector2 = Vector2.ZERO

@onready var ball: Sprite2D = $Ball


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Hello, Godot!")
	velocity = Vector2(1, 1).normalized() * speed
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	ball.position+=velocity*delta
	_check_bounce()
func _check_bounce() -> void:
	var bounds: Vector2=get_viewport_rect().size
	if ball.position.x <= 0 or ball.position.x >= bounds.x:
		velocity.x *=-1
	if ball.position.y <= 0 or ball.position.y >= bounds.y:
		velocity.y *= -1
