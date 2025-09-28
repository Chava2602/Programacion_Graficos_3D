# Láser 2D Integrado (Godot 4)
- `laser_package/BeamShoot.gd` (rayo instantáneo, cooldown 3 s)
- `laser_package/ProjectileShoot.gd` + `laser_package/Laser.tscn` (proyectil)

## Uso rápido
1. `Project → Project Settings → Input Map`: crea `shoot` con tecla Space.
2. En la escena `Player.tscn`, hay un nodo hijo `Shooter` con `BeamShoot.gd` ya adjunto.
3. Ajusta `shoot_cooldown`, `laser_length`, `laser_damage` en el inspector de `Shooter`.
4. Para proyectil, cambia el script del `Shooter` a `ProjectileShoot.gd` y asigna `laser_scene = Laser.tscn`.