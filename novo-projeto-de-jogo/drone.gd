
extends CharacterBody2D

signal vidas_atualizadas(vidas)
signal morreu

@export var velocidade: float = 300.0

var pode_receber_dano: bool = true

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var invulnerability_timer: Timer = $InvulnerabilityTimer


func _ready():
	vidas_atualizadas.emit(Global.health)


func _physics_process(_delta):
	if Global.health <= 0:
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

	Global.health -= 1

	# Impede que a vida fique negativa
	Global.health = max(Global.health, 0)

	print("Vida restante: ", Global.health)

	vidas_atualizadas.emit(Global.health)

	pode_receber_dano = true
	invulnerability_timer.start()

	if Global.health <= 0:
		morreu.emit()
		die()


func _on_invulnerability_timer_timeout():
	pode_receber_dano = true


func die():
	print("Game Over - O drone morreu!")

	Global.health = 3

	get_tree().reload_current_scene()
