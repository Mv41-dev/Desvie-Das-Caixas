
extends Node2D

@export var tempo_fase: float = 40.0

var tempo_restante: float = 40.0
var fase_terminada: bool = false

@onready var drone = $Drone
@onready var tempo_label: Label = $HUD/TempoLabel
@onready var mensagem_label: Label = $HUD/MensagemLabel


func _ready():
	GlobalMusic.tocar(
		preload("res://2frers - EYES ON US.mp3")
	)
	tempo_restante = tempo_fase
	mensagem_label.text = ""
	atualizar_tempo()

	drone.morreu.connect(perder_fase)


func _process(delta):
	if fase_terminada:
		return

	tempo_restante -= delta

	if tempo_restante <= 0:
		tempo_restante = 0
		atualizar_tempo()
		vencer_fase()
		return

	atualizar_tempo()


func atualizar_tempo():
	tempo_label.text = "Tempo: " + str(ceil(tempo_restante)) + "s"


func vencer_fase():
	if fase_terminada:
		return

	fase_terminada = true

	drone.set_physics_process(false)

	get_tree().change_scene_to_file("res://vitória.tscn")


func perder_fase():
	if fase_terminada:
		return

	fase_terminada = true
	mensagem_label.text = "GAME OVER! VOCE PERDEU!"
