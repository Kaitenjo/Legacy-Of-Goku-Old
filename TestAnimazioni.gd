extends Node2D

var a: float = 0
var b: float = 0.5
var incremento: float = 0
var sali: bool = true
onready var sprite: AnimatedSprite = $YSort/KinematicBody2D/Sprite

func _physics_process(delta):
	incremento = (incremento + 0.01 if sali else incremento - 0.01)
	sprite.material.set("shader_param/line_thickness", incremento)
	if sali: 
		if incremento == 0.5: 
			sali = false
	elif incremento == 0: 
		sali = true
