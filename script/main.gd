extends Node

var total_coins: int = 0

func _ready() -> void:
	add_to_group("main")
	$coin.text = str(Global.total_coins)
	$button_slide.play("slider")


func _on_character_pressed() -> void:
	$click.play()
	$Character/tag/car.hide()
	$Character/tag/upgrade.hide()
	$Character/tag/level.hide()
	$Character/tag/Character.show()

















func _on_level_mouse_entered() -> void:
	$hover.play()
func _on_garage_mouse_entered() -> void:
	$hover.play()
func _on_character_mouse_entered() -> void:
	$hover.play()
func _on_upgrade_mouse_entered() -> void:
	$hover.play()
func _on_play_mouse_entered() -> void:
	$hover.play()
func _on_select_mouse_entered() -> void:
	$hover.play()
