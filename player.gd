extends CharacterBody3D

var aimer_scene = preload("res://Objects/aim.tscn")

const SPEED = 2.0

var aiming = false
var power = 0

func _ready():
	var aim_drop = aimer_scene.instantiate()
	aim_drop.control = self
	$"../Table/SubViewport/Balleroom".add_child(aim_drop)
	#add_child(aimer_scene)

func _physics_process(_delta):
	if aiming:
		if power < 100:
			power += 1
		if Input.is_action_just_pressed("aim"):
			$AnimationPlayer.play("Shoot")
			$"Aim Cooldown".start()
	else:
		power = 0
		if Input.is_action_just_pressed("aim"):
			aiming = true
			$AnimationPlayer.play("Aim")
	
	
	if Input.is_action_pressed("camera_left"):
		rotation.y -= deg_to_rad(1)
	if Input.is_action_pressed("camera_right"):
		rotation.y += deg_to_rad(1)

	var input_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


func _on_aim_cooldown_timeout():
	aiming = false
