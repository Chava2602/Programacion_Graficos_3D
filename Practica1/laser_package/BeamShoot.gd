extends Node2D

@export var shoot_cooldown: float = 3.0
@export var laser_length: float = 1200.0
@export var laser_damage: int = 1

var can_shoot: bool = true
@onready var owner_node: Node2D = get_parent()

func _input(event):
    if event.is_action_pressed("shoot") and can_shoot:
        _shoot_beam()

func _shoot_beam() -> void:
    can_shoot = false
    var origin: Vector2 = owner_node.global_position
    var mouse_pos: Vector2 = get_global_mouse_position()
    var direction: Vector2 = (mouse_pos - origin).normalized()
    var to: Vector2 = origin + direction * laser_length

    var space := get_world_2d().direct_space_state
    var params := PhysicsRayQueryParameters2D.create(origin, to)
    params.exclude = [owner_node]
    params.collide_with_areas = true
    params.collide_with_bodies = true

    var res := space.intersect_ray(params)
    var hit_point: Vector2 = to

    if res:
        hit_point = res.position
        var collider = res.collider
        if collider and collider.has_method("apply_damage"):
            collider.apply_damage(laser_damage)

    _spawn_line(origin, hit_point)
    await get_tree().create_timer(shoot_cooldown).timeout
    can_shoot = true

func _spawn_line(a: Vector2, b: Vector2) -> void:
    var l := Line2D.new()
    l.width = 6
    l.default_color = Color(1, 0.2, 0.2)
    l.add_point(owner_node.to_local(a))
    l.add_point(owner_node.to_local(b))
    owner_node.add_child(l)
    var t := owner_node.create_tween()
    t.tween_property(l, "width", 0, 0.12)
    t.tween_callback(Callable(l, "queue_free"))