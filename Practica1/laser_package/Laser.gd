extends Area2D

@export var speed: float = 1000.0
@export var life_time: float = 1.0
@export var damage: int = 1

var velocity: Vector2 = Vector2.ZERO

func _ready() -> void:
    body_entered.connect(_on_body_entered)
    await get_tree().create_timer(life_time).timeout
    queue_free()

func _physics_process(delta: float) -> void:
    global_position += velocity * delta

func _on_body_entered(body: Node) -> void:
    if body and body.has_method("apply_damage"):
        body.apply_damage(damage)
    queue_free()