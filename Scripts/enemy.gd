extends CharacterBody3D

var direction : Vector3
var input_dir : Vector2
var dt : float
var targetRot = 0
var toPlr : Vector3

@export var SPEED = 10.0
const JUMP_VELOCITY = 5

@onready var camPiv = $CamPivot
@onready var cam: Camera3D = $CamPivot/Camera3D
@onready var char = $Character
@onready var mesh: MeshInstance3D = $Character/MeshInstance3D
@onready var animPlr: AnimationPlayer = $AnimationPlayer


@export var health = 10

@onready var plr: CharacterBody3D = $"../../Player"
@onready var shootT: Timer = $Stuff/ShootTimer
@onready var stunT: Timer = $Stuff/Stun


func flatten(vector: Vector3) -> Vector3:
	return Vector3( vector.x, 0, vector.z)

func move() -> void:
	direction = flatten(toPlr).normalized()
	char.rotation.y = lerp_angle(char.rotation.y, targetRot, dt * 12)
	
	if direction and stunT.is_stopped():
		velocity.x = lerp(velocity.x, direction.x * SPEED, dt * 8)
		velocity.z = lerp(velocity.z, direction.z * SPEED, dt * 8)
		targetRot = atan2(-direction.x, -direction.z)
	else:
		if is_on_floor():
			velocity = lerp(velocity, Vector3.ZERO + Vector3(0,velocity.y,0), 8 * dt)
	

func _physics_process(delta: float) -> void:
	dt = delta
	toPlr = plr.position - position
	
	setAim()
	addGravity()
	
	move()
	move_and_slide()
	checkLife()
	
	
	
	
	
func addGravity() -> void:
	if not is_on_floor():
		velocity += get_gravity() * dt
	
func jump() -> void:
	velocity.y = JUMP_VELOCITY


func setAim() -> void:
	pass

const EBULLET = preload("uid://dyw3l3ofa4vvn")

func Shoot():
	var new = EBULLET.instantiate()
	new.dir = toPlr.normalized()
	$"../../Stuff/Bullets".add_child(new)
	new.position = position + Vector3(0,1,0)



func checkLife() -> void:
	if health <= 0:
		plr.gotKill(self)
		queue_free()
	if position.y < -15:
		queue_free()

func damage(dmg : float):
	health -= dmg
	animPlr.play("Hit")
	

func stun(time : float):
	if time > stunT.time_left:
		stunT.start(time)

func knockback(dir : Vector3):
	velocity = dir

func _on_shoot_timer_timeout() -> void:
	if stunT.is_stopped():
		Shoot()
