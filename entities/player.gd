extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var area_2d: Area2D = $Area2D

const PROJETIO_1 = preload("uid://41i6ttl1cial")


enum PlayerState {
	dead,
	impulso
}

const SPEED = 300

var status: PlayerState

func _ready() -> void:
	go_to_impulso()

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("space"):
		atirar()
	
	match status:
		PlayerState.impulso:
			impulso(delta)
		PlayerState.dead:
			dead_state()

	move_and_slide()

func go_to_dead():
	status = PlayerState.dead
	anim.play("explosao")
	timer.start()

func go_to_impulso():
	status = PlayerState.impulso

func dead_state():
	velocity = Vector2.ZERO

func impulso(delta:float):
	move(delta)

func atirar():
	var tiro = PROJETIO_1.instantiate()
	add_sibling(tiro)
	tiro.position = self.position
	tiro.set_dirention(1)

func move(delta:float):
	var directionX = Input.get_axis("a", "d",)

	if directionX:
		velocity.x = move_toward(velocity.x, directionX* SPEED, 50)
		if directionX == 1:
			anim.play("direita")
		else:
			anim.play("esquerda")
	
	else:
		velocity.x = move_toward(velocity.x, 0, 100)
		anim.play("default")
	
	var directionY = Input.get_axis("w", "s",)
	
	if directionY:
		velocity.y = directionY * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

func _on_area_2d_area_entered(area: Area2D) -> void:
	area_2d.set_deferred("monitoring", false)
	collision_shape_2d.set_deferred("monitoring", false)
	go_to_dead()

func _on_animated_sprite_2d_animation_finished() -> void:
	#if anim.animation == "explosao":
		#self.queue_free()
		pass


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scane/game_over.tscn")
