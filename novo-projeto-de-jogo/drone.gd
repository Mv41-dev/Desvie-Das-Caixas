
extends CharacterBody2D

signal vidas_atualizadas(vidas)
signal morreu

@export var velocidade: float = 300.0
@export var vidas: int = 3

var pode_receber_dano: bool = true

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var invulnerability_timer: Timer = $InvulnerabilityTimer


func _ready():
	vidas_atualizadas.emit(vidas)


func _physics_process(_delta):
	if vidas <= 0:
		return

	# Movimento somente para cima e para baixo
	var direcao = Input.get_axis("cima", "baixo")

	velocity.x = 0
	velocity.y = direcao * velocidade

	move_and_slide()

	# Impede o drone de sair da tela
	var altura = get_viewport_rect().size.y

	global_position.y = clamp(
		global_position.y,
		40.0,
		altura - 40.0
	)


func receber_dano():
	if not pode_receber_dano:
		return

	vidas -= 1

	vidas_atualizadas.emit(vidas)

	pode_receber_dano = false
	invulnerability_timer.start()

	if vidas <= 0:
		morreu.emit()


func _on_invulnerability_timer_timeout():
	pode_receber_dano = true
