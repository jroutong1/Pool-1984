extends StaticBody2D

var balls_in = []


func _on_holes_body_entered(body):
	if body.id != 0:
		body.queue_free()
		balls_in.append(body.id)
		var new_ui = load("res://Objects/ball_ui.tscn").instantiate()
		new_ui.number = body.id
		$"../../../../CanvasLayer/VBoxContainer".add_child(new_ui)
		
	if body.id == 0:
		body.reset()
