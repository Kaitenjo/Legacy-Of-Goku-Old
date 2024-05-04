extends Node2D
	
func init(position: Vector2, damage) -> Node2D:
	self.position += position
	damage = str(damage)
	for node in [$Control/Label, $Node2D/Control/Label]:
		node.text = damage
		node.rect_position.x -= 6 * damage.length()
	return self
	
func _ready() -> void:
	yield(Utility.animate(self, "position", self.position, self.position + Vector2(0, -10), 0.4), "completed")
	queue_free()
