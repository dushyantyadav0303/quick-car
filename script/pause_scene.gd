extends Control

func resume():
	get_tree().paused = false

func pause():
	get_tree().paused = true

func _on_resume_button_pressed():
	resume()

func _on_restart_button_pressed():
	resume()
	get_tree().reload_current_scene()
