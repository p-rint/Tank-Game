extends Area3D

var dir : Vector3
var speed = 20
var damage = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += dir * (speed * delta)


func _on_area_entered(area: Area3D) -> void:
	if area.name == "Hurtbox":
		var enemy = area.get_parent()
		var knockdir = dir * Vector3(1,0,1)
		
		enemy.damage(damage)
		enemy.knockback(knockdir * 10)
		enemy.stun(2)
