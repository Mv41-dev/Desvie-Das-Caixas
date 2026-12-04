
extends Control

func _ready():
	$CenterContainer/VBoxContainer/JogarNovamenteButton.pressed.connect(jogar_novamente)
	$CenterContainer/VBoxContainer/MenuPrincipalButton.pressed.connect(voltar_menu)


func jogar_novamente():
	Global.health = 3
	get_tree().change_scene_to_file("res://level.tscn")


func voltar_menu():
	get_tree().change_scene_to_file("res://Menu.tscn")


func _on_jogar_novamente_button_pressed() -> void:
	pass # Replace with function body.


func _on_menu_principal_button_pressed() -> void:
	pass # Replace with function body.
