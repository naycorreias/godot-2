extends Area2D

var perto_da_porta = false

func _process(delta):
	if Input.is_action_just_pressed("interagir"):
		if perto_da_porta == true:
			abrir_porta()

func abrir_porta():
	print("SUCESSO: A porta abriu!")


func _on_body_entered(body):
	perto_da_porta = true
	print("Jogador entrou na área.")

func _on_body_exited(body):
	perto_da_porta = false
	print("Jogador saiu da área.")
