
extends AudioStreamPlayer


func tocar(musica: AudioStream, reiniciar: bool = false):
	if musica == null:
		return

	# Evita reiniciar a mesma música desnecessariamente
	if stream == musica and playing and not reiniciar:
		return

	stream = musica
	play()


func parar():
	stop()


func alterar_volume(volume_db: float):
	volume_db = clampf(volume_db, -40.0, 6.0)
	volume_db = volume_db
