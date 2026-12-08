extends Area2D

const LIPS = preload("uid://cc5qe1epkwp31")
const BON_BON = preload("uid://cfwo3hhtjogv8")
const ALANS = preload("uid://c4tfbhlcbgi8i")

@onready var timer: Timer = $Timer

@onready var ponto_1: Node2D = $ponto1
@onready var ponto_2: Node2D = $ponto2
@onready var ponto_3: Node2D = $ponto3
@onready var ponto_4: Node2D = $ponto4
@onready var ponto_5: Node2D = $ponto5
@onready var ponto_6: Node2D = $ponto6
@onready var ponto_7: Node2D = $ponto7
@onready var ponto_8: Node2D = $ponto8
@onready var ponto_9: Node2D = $ponto9
@onready var ponto_10: Node2D = $ponto10

var inimigos : Array[PackedScene] = [LIPS,BON_BON,ALANS]
@onready var pontos : Array[Node2D] = [ponto_1,ponto_2,ponto_3,ponto_4,ponto_5,ponto_6,ponto_7,ponto_8,ponto_9,ponto_10]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


#func sorteio():
	#var sorteio_inimigo = randi_range(1,3)
	#var sorteio_ponto = randi_range(1,10)
	
	

func _on_timer_timeout() -> void:
	var sorteio_inimigo = randi_range(0,2)
	var sorteio_ponto = randi_range(0,9)
	var inimigo = inimigos[sorteio_inimigo].instantiate()
	add_sibling(inimigo)
	inimigo.position = pontos[sorteio_ponto].global_position
	$Timer.start(clampf(5.0 / (1.0 + Global.score * 0.01), 0.5, 5.0))
