extends Area3D

var dir : Vector3
var speed = 20
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += dir * (speed * delta)


func _on_area_entered(area: Area3D) -> void:
	if area.name == "PHurtbox":
		area.get_parent().damage(1)
		
