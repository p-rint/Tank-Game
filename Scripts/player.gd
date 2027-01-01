extends CharacterBody3D

var direction : Vector3
var input_dir : Vector2
var dt : float
var targetRot = 0
var camForw : Vector3

@export var SPEED = 10.0
const JUMP_VELOCITY = 5

@onready var camPiv = $CamPivot
@onready var cam: Camera3D = $CamPivot/Camera3D
@onready var char = $Character
@onready var mesh: MeshInstance3D = $Character/MeshInstance3D

@export var health : float = 10.0

@onready var UI: CanvasLayer = $"../UI"

@export var mouseLocked = false

var scrap = 0

func flatten(vector: Vector3) -> Vector3:
	return Vector3( vector.x, 0, vector.z)

func move() -> void:
	direction = flatten($CamPivot.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	char.rotation.y = lerp_angle(char.rotation.y, targetRot, dt * 12)
	
	if direction:
		velocity.x = lerp(velocity.x, direction.x * SPEED, dt * 8)
		velocity.z = lerp(velocity.z, direction.z * SPEED, dt * 8)
		targetRot = atan2(-direction.x, -direction.z)
	else:
		if is_on_floor():
			velocity = lerp(velocity, Vector3.ZERO + Vector3(0,velocity.y,0), 8 * dt)
	

func _physics_process(delta: float) -> void:
	dt = delta
	camForw = $CamPivot.global_transform.basis.z.normalized()
	setAim()
	addGravity()
	runInputs()
	
	move()
	move_and_slide()
	checkLife()
	
	
	
	
func addGravity() -> void:
	if not is_on_floor():
		velocity += get_gravity() * dt
	
func jump() -> void:
	velocity.y = JUMP_VELOCITY



func runInputs() -> void:
	#if Input.is_action_just_pressed("Jump") and is_on_floor():
		#jump()

	if Input.is_action_just_pressed("Shoot") and is_on_floor():
		Shoot()
	
	input_dir = Input.get_vector("Left", "Right", "Up", "Down")
	


func setAim() -> void:
	var shootDir = -camForw * 10
	#$"../Top".position = $Character/Top.global_position + shootDir
	#shoot_Ray.target_position = shootDir


const PBULLET = preload("uid://4rqqhwgak2ln")

func Shoot():
	var new = PBULLET.instantiate()
	new.dir = -camForw
	$"../Stuff/Bullets".add_child(new)
	new.position = position + Vector3(0,1,0)
	#UI.showUpgrades()
	
	

func damage(dmg : float):
	health -= dmg

func gotKill(enemy : CharacterBody3D):
	scrap += 1


func checkLife() -> void:
	if health <= 0:
		
		get_tree().change_scene_to_file("res://Scenes/main.tscn")
	if position.y < -15:
		get_tree().change_scene_to_file("res://main.tscn")


func _button3_up() -> void:
	pass # Replace with function body.
