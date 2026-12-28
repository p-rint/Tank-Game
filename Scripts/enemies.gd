extends Node3D

@onready var player: CharacterBody3D = $"../Player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func flatten(vector: Vector3) -> Vector3:
	return Vector3( vector.x, 0, vector.z)

#func moveEnemies():
	#for enemy in get_children():
		#var direction = flatten(enemy.position - player.position).normalized()
		#
		#if direction:
			#enemy.velocity.x = lerp(enemy.velocity.x, direction.x * SPEED, dt * 8)
			#enemy.velocity.z = lerp(enemy.velocity.z, direction.z * SPEED, dt * 8)
		#else:
			#if is_on_floor():
				#velocity = lerp(velocity, Vector3.ZERO + Vector3(0,velocity.y,0), 8 * dt)
		#
		#var targetRot = atan2(-direction.x, -direction.z)
		#enemy.char.rotation.y = lerp_angle(enemy.char.rotation.y, enemy.targetRot, dt * 12)
