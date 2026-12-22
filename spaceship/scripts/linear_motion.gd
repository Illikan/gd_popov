extends Node2D

var velocity: Vector2 = Vector2(0, 0)
var angular_speed: float = 0.1

@onready var size = get_node("Asteroid").texture.get_size()

signal colided


func _ready() -> void:
	velocity = Vector2(randi_range(-100,100), randi_range(-100, 100))
	angular_speed = randf_range(0.1, 0.5)


func _process(delta: float) -> void:
	rotation += angular_speed * delta
	var half_size: Vector2 = size * 0.5
	var limit := get_viewport_rect().size - half_size
	var next := position + velocity * delta
	position = next.clamp(half_size, limit)
	if position.x != next.x:
		velocity.x = -velocity.x
	if position.y != next.y:
		velocity.y = -velocity.y

func _on_asteroid_area_area_entered(area: Area2D) -> void:
	if area.name == "ShipArea":
		colided.emit()
