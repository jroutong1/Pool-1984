extends Area2D

var target = ""
var control

func _on_body_entered(body):
	target = body


func _on_body_exited(_body):
	target = ""

func _physics_process(_delta):
	position.x = control.position.x*100
	position.y = control.position.z*100
	rotation = deg_to_rad(rad_to_deg(control.rotation.y))
	
	if !(str(target) == ""):
		if control.aiming:
			if Input.is_action_just_pressed("aim"):
					var aim_dir = position.direction_to(target.position) * (control.power*6)
					target.apply_central_impulse(aim_dir)
