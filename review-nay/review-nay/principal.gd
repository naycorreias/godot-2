extends Control

var senha_correta = "1234"
var erros = 0

# Conecta as variáveis aos nós da tela
@onready var input_senha = $LineEdit
@onready var label_feedback = $Label

func _on_button_pressed():
	var tentativa = input_senha.text
	
	if erros >= 3:
		label_feedback.text = "Acesso Bloqueado!"
	elif tentativa == senha_correta:
		label_feedback.text = "Senha correta"
		erros = 0 
	elif tentativa.length() < 3:
		label_feedback.text = "Senha muito curta"
		erros += 1
	else:
		label_feedback.text = "Senha incorreta"
		erros += 1
		
	if erros == 3:
		label_feedback.text = "Acesso Bloqueado!"
