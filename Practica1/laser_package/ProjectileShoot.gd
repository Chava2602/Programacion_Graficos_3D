extends Node2D
@export var shoot_cooldown: float = 3.0
@export var laser_scene: PackedScene
var can_shoot: bool = true
@onready var owner_node: Node2D = get_parent()

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("shoot") and can_shoot:
		_shoot_projectile()

func _shoot_projectile() -> void:
	if laser_scene == null:
		var fallback := load("res://laser_package/Laser.tscn")
		if fallback and fallback is PackedScene:
			laser_scene = fallback
		else:
			push_error("No se pudo cargar res://laser_package/Laser.tscn. Revisa el path.")
			return
	can_shoot = false
	var laser = laser_scene.instantiate()
	laser.global_position = owner_node.global_position
	var dir: Vector2 = Vector2.RIGHT.rotated(owner_node.global_rotation)
	if laser.has_variable("velocity"):
		laser.velocity = dir * laser.speed
	else:
		laser.set("velocity", dir * laser.get("speed"))
	get_tree().current_scene.add_child(laser)
	await get_tree().create_timer(shoot_cooldown).timeout
	can_shoot = true
