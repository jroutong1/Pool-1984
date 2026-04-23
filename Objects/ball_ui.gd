extends Control

var number = 0

func _ready():
	get_node(str(number)).visible = true
