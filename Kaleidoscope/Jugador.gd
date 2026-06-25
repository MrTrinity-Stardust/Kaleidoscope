extends KinematicBody2D
class_name Jugador

#---------Variables--------
var velocidad: int = 100
var animacion: String = ""

#---------Nodos guardados en variables
onready var animaciones: AnimatedSprite = $sprites
onready var mira: RayCast2D = $RayCast2D

func _physics_process(_delta):
	var movimiento: Vector2 = Vector2()
	
	if Input.is_action_pressed("ui_up"):
		movimiento.y -= velocidad
		mira.cast_to = Vector2(0, -50)
		animacion = "mov_arriba"

	elif Input.is_action_pressed("ui_down"):
		movimiento.y += velocidad
		mira.cast_to = Vector2(0, 50)
		animacion = "mov_abajo"

	elif Input.is_action_pressed("ui_left"):
		movimiento.x -= velocidad
		mira.cast_to = Vector2(-50, 0)
		animacion = "mov_izq"

	elif Input.is_action_pressed("ui_right"):
		movimiento.x += velocidad
		mira.cast_to = Vector2(50, 0)
		animacion = "mov_der"

	else:
		match mira.cast_to:
			Vector2(0, -50):
				animacion = "quieto_arriba"
			Vector2(0, 50):
				animacion = "quieto_abajo"
			Vector2(-50, 0):
				animacion = "quieto_izq"
			Vector2(50, 0):
				animacion = "quieto_der"

# warning-ignore:return_value_discarded
	move_and_slide(movimiento)
	animaciones.play(animacion)
