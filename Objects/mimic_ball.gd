extends AnimatedSprite3D

var type
var follow

func _ready():
	frame = type

func _physics_process(_delta):
	position.x = follow.position.x*0.01
	position.z = follow.position.y*0.01
	position.y = 0.164
