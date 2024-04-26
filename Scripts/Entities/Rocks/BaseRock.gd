extends StaticBody2D
class_name Rock

var hits = 0
var destroyed = false

func _on_Area2D_area_entered(area):
	if not area.type == AttackArea.Type.RayAbility and hits > 0:
		hits -= 1
		yield(Utility.shake($AnimatedSprite, "position", $AnimatedSprite.position, 0.29, -7, 7), "completed")
	elif not destroyed:
		destroyed = true
		remove_child($CollisionShape2D)
		self.call_deferred("remove_child", $Area2D)
		AudioManager.play_environment_sound("RockDestroyed")
		$AnimatedSprite.play("Destroyed")
		
		var random = randf()
		var drop = "Energy" if Utility.random_int(0, 1) else "Meat"
		
		if random >= 0.8:
			drop += "3"
		elif random >= 0.5 and random < 0.8:
			drop += "2"
		elif random >= 0.1 and random < 0.5:
			drop += "1"
		else:
			drop = ""
		
		if drop: Events.emit_signal("add_drop", drop, position + $AnimatedSprite.position)
		yield($AnimatedSprite, "animation_finished")
		queue_free()
		

