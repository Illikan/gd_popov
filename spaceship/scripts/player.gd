extends Node2D

var speed: float = 0
var max_speed: float = 500
var velocity: Vector2 = Vector2(0,0)

@onready var speed_label: Label = get_node("SpeedLabel")
@onready var shield: Sprite2D = get_node("ShipSprite/ShieldSprite")

var shield_restoration: float = 0
var life_time: float = 0
var life_label: Label

func _ready() -> void:
	var layer := CanvasLayer.new()
	life_label = Label.new()
	life_label.position = Vector2(10, 10)
	layer.add_child(life_label)
	add_child(layer)


func _process(delta: float) -> void:
	var throttle := Input.get_axis("ui_down", "ui_up")
	var turn := Input.get_axis("ui_left", "ui_right")
	speed = clampf(speed + throttle * 50.0 * delta, 0.0, max_speed)
	rotation += turn * 5.0 * delta
	velocity = Vector2.DOWN.rotated(rotation) * speed
	position += velocity * delta

	life_time += delta
	life_label.text = "Life time: %.1f s" % life_time
	speed_label.text = "%f" % speed
	speed_label.pivot_offset = speed_label.size / 2
	speed_label.rotation = -rotation

	shield_restoration = maxf(0.0, shield_restoration - delta)
	shield.visible = shield_restoration == 0.0

func damaged():
	life_time = 0
	life_label.text = "Life time: 0.0 s"
	shield.visible = false
	shield_restoration = 1.0
