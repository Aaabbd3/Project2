extends RigidBody3D

@onready var Collide = $CollisionShape3D
@onready var CueBall = $"../CueBall"
var Power = 0.2
var Switch = false
var WaitTime = 0
var PosX = -37
var AngX = 0
var PosZ = 0
var AngZ = -15

func _physics_process(delta: float) -> void:
	
	if Input.is_action_pressed("AimLeft"):
		if AngX >= -3:
			AngX -= 3 * delta
	if Input.is_action_pressed("AimRight"):
		if AngX <= 3:
			AngX += 3 * delta
	if Input.is_action_pressed("AimUp"):
		if AngZ >= -16:
			AngZ -= 1 * delta
	if Input.is_action_pressed("AimDown"):
		if AngZ <= -14:
			AngZ += 1 * delta
	
	if WaitTime > 1:
		WaitTime -= 1 * delta
		
	if WaitTime < 1 and WaitTime > 0.8:
		WaitTime = 0
		
	if Input.is_action_pressed("Shoot") and WaitTime <= 0:
		if Power <= 0.2:
			Switch = false
		if Power >= 4:
			Switch = true
		if Switch == false:
			Power += 2 * delta
		if Switch == true:
			Power -= 2 * delta
		
	if Input.is_action_just_released("Shoot") and WaitTime <= 0:
		WaitTime = 6
		apply_impulse(basis.x * 10.0 * Power)
		Power = 0.2
		
	if WaitTime <= 0 and not Input.is_action_pressed("Shoot"):
		var Dir = -(Vector2(global_position.x, global_position.z) - Vector2(CueBall.global_position.x, CueBall.global_position.z))
		linear_velocity = Vector3(0,0,0)
		angular_velocity = Vector3(0,0,0)
		rotation.y = 0
		global_position.y = 12
		rotation_degrees.x = AngX
		rotation_degrees.z = AngZ
		global_position.x = CueBall.global_position.x + PosX
		global_position.z = CueBall.global_position.z + PosZ
