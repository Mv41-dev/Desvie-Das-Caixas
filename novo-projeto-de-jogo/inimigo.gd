
extends CharacterBody2D

@export var velocidade: float = 500.0

var direcao: float = 1.0

func _ready():
	if randf() < 0.5:
		direcao = -1.0
	else:
		direcao = 1.0


func _physics_process(delta):
	velocity.x = direcao * velocidade
	velocity.y = 0

	var colisao = move_and_collide(velocity * delta)

	if colisao:
		var corpo = colisao.get_collider()

		if corpo.has_method("receber_dano"):
			corpo.receber_dano()

			# Afasta a caixa um pouco do Drone para evitar
			# que fique presa na colisão.
			direcao *= -1.0
		else:
			# Ricocheteia nas paredes.
			direcao *= -1.0

	if global_position.x < -50 or global_position.x > get_viewport_rect().size.x + 50:
		queue_free()
