extends Node2D

@onready var player = get_node("Player")
@onready var asteroid = get_node("Asteroid")
@onready var enemy = $Enemy
@onready var enemies = $Enemies
@onready var enemy_scene = preload("res://scenes/enemy.tscn")
var count: int = 10

func _ready() -> void:
	asteroid.colided.connect(player.damaged)
	enemy.colided.connect(player.damaged)
	for i in range(count - 1):
		var enemy_instance = enemy_scene.instantiate()
		enemy_instance.scale = Vector2(0.5,0.5)

		enemy_instance.colided.connect(player.damaged)
		enemies.add_child(enemy_instance)


func _process(delta: float) -> void:
	enemy.orbit(player.position, enemy.orbit_radius)
	for child in enemies.get_children():
		child.cohesion(enemies)
		child.separate(enemies)
		child.borders()
