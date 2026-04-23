extends RigidBody2D

var irl_ball_scene = preload("res://Objects/mimic_ball.tscn")

@export var bal = 0

var id
var should_teleport = false
var target_pos

func _ready():
	id = bal
	gravity_scale = 0
	visible = false
	$Sprite.frame = bal
	var ball_dropp = irl_ball_scene.instantiate()
	ball_dropp.type = bal
	ball_dropp.follow = self
	add_child(ball_dropp)
	
func _physics_process(_delta):
	if id == 0:
		#if Input.is_action_just_pressed("aim"):
		#	#apply_central_impulse(Vector2(-600, 0))
		#	apply_impulse(Vector2(-600, 0), Vector2(0, 0))
		pass

func reset():
	teleport_to(Vector2(647.0, 192.0))

func teleport_to(pos: Vector2):
	target_pos = pos
	should_teleport = true

func _integrate_forces(state: PhysicsDirectBodyState2D):
	if should_teleport:
		state.transform.origin = target_pos
		state.linear_velocity = Vector2.ZERO # Stop movement upon arrival
		should_teleport = false
