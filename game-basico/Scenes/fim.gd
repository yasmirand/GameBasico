extends Area2D


@onready var label: Label = $"../Label"
func _ready():
	label.hide()

func _on_body_entered(body):
	if body.name == 'Player':
		label.visible = true
		
	pass 
