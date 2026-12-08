extends Area2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var SPEEP = 100
var direction = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match direction:
		1:
			position.y -= SPEEP * delta
		2:
			position.y += SPEEP * delta
		3:
			position.x -= SPEEP * delta
		4:
			position.x += SPEEP * delta

func set_dirention(direncion):
	self.direction = direncion
	
func _on_timer_timeout() -> void:
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	queue_free()
