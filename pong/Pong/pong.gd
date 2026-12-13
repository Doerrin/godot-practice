extends Area2D

var vec_x:int = 3
var vec_y:int = 3

var init_pos

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	init_pos = position
	self.add_to_group("Ball")
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	position = position + Vector2(vec_x, vec_y)

func _reset_pos():
	if position.x <= 576:
		Point.point1 += 1
	else:
		Point.point2 += 1
	vec_x = 3
	vec_y = 3
	position = init_pos
