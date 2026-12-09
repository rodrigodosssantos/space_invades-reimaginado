extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var area_2d: Area2D = $Area2D

const PROJETIO_INIMIGO = preload("uid://dp681m6lnoik0")

enum Inimigostate{
	idel,
	dead,
	atack
}

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var state:Inimigostate
var can_tiro = true

func _ready() -> void:
	go_to_idle_stete()

func _physics_process(delta: float) -> void:
	
	if anim.frame == 3 && can_tiro == true && anim.animation == "default":
		go_to_atack()
	elif anim.frame == 4:
		can_tiro = true
	
	velocity.y = 15
	
	match state:
		Inimigostate.idel:
			idle_state()
		Inimigostate.dead:
			dead_state()
		Inimigostate.atack:
			atack()

	move_and_slide()
	
func go_to_dead_state():
	anim.play("explosao")
	state = Inimigostate.dead
	Global.score += 1
	

func go_to_idle_stete():
	anim.play("default")
	state = Inimigostate.idel
	
	
func go_to_atack():
	state = Inimigostate.atack
	
func atack():
	var tiro = PROJETIO_INIMIGO.instantiate()
	var tiro2 = PROJETIO_INIMIGO.instantiate()
	var tiro3 = PROJETIO_INIMIGO.instantiate()
	var tiro4 = PROJETIO_INIMIGO.instantiate()
	add_sibling(tiro)
	add_sibling(tiro2)
	add_sibling(tiro3)
	add_sibling(tiro4)
	tiro.position = self.position
	tiro2.position = self.position
	tiro3.position = self.position
	tiro4.position = self.position
	tiro.set_dirention(3)
	tiro2.set_dirention(4)
	tiro3.set_dirention(1)
	tiro4.set_dirention(2)
	can_tiro = false
	
	go_to_idle_stete()
	
func idle_state():
	pass

func dead_state():
	pass

func _on_area_2d_area_entered(_area: Area2D) -> void:
	area_2d.set_deferred("monitoring", false)
	collision_shape_2d.set_deferred("monitoring", false)
	go_to_dead_state()
	
func _on_animated_sprite_2d_animation_finished() -> void:
	if anim.animation == "explosao":
		self.queue_free()
		

func _on_tempo_vida_timeout() -> void:
	queue_free()
