extends CharacterBody2D
@onready var personagem = $AnimatedSprite2D
var grav := 10
var speed := 100
var pulo := 300
func _process(delta):
	if !is_on_floor():
		velocity.y += grav
	move_and_slide()
	
	if Input.is_action_pressed("left"):
		velocity.x = -speed
		personagem.play("run")
		$AnimatedSprite2D.flip_h = false

	elif Input.is_action_pressed("right"):
		velocity.x = speed
		personagem.play("run")
		$AnimatedSprite2D.flip_h = true

	else:
		velocity.x = 0
		personagem.stop()
		
	if is_on_floor() and Input.is_action_just_pressed("up"):
		velocity.y = -pulo
	
		
