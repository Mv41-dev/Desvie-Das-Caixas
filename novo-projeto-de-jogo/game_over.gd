extends Control

# Função ativada quando o jogador clica no botão com o mouse ou teclado

func _on_button_pressed() -> void:
 get_tree().change_scene_to_file("res://level.tscn")


func _on_button_2_pressed() -> void:
 get_tree().change_scene_to_file("res://Menu.tscn")
