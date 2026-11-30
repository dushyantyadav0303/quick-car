extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.set_position($"destination point".global_position)
	$"../../portal effect".play()
