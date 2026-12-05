extends CanvasLayer

var coins_collected = 0
var fuel = 100
var is_out_of_fuel := false
var fuel_drain = 5
var total_flip = 0
var time: float = 0.0
var speed: float = 0.0
func _ready() -> void:
	add_to_group("ui")
	#$fuelgauge.stop() 
	_update_fuel_gauge()
	pause_menu_hide()
	$dead.hide()
	get_tree().paused = false
	$won.hide()



func _process(delta: float) -> void:
	time += delta
	if fuel > 0:
		fuel = max(fuel - fuel_drain * delta, 0.0)
		_update_fuel_gauge()
	if fuel <= 0 and not is_out_of_fuel:
		is_out_of_fuel = true
		$AnimationPlayer.stop()
		out_of_fuel()   
	elif fuel < 30:
		if not $AnimationPlayer.is_playing():
			$AnimationPlayer.play("low fuel ")

	else:
		$AnimationPlayer.stop()

func _update_fuel_gauge() -> void:
	#$fuelgauge.frame = roundi(fuel / 100.0 * 77)
	#print(fuel)
	var target2 = lerp(-6.0, 105.0, fuel / 100.0)
	$RedGaugeNeedleSprite2.rotation_degrees = lerp($RedGaugeNeedleSprite2.rotation_degrees, target2, 0.05)


func out_of_fuel() -> void:
	get_tree().call_group("game", "stop")
	get_tree().call_group("ui", "dead", "OUT OF FUEL")
	#print("out of fuel")
func recover_fuel() -> void:
	get_tree().call_group("game", "play")
	$dead.hide()
	
	
func add_coin():
	coins_collected += 50
	%Label.text = str(coins_collected)
	$won/coins.text = str(coins_collected)
	
func add_fuel():
	fuel = min(fuel + 50, 100.0)
	_update_fuel_gauge()
	if is_out_of_fuel:
		is_out_of_fuel = false
		recover_fuel()
	
# ahhh maths!!!
func set_speed(ratio: float) -> void:
	speed = lerp(speed, ratio, 0.05)
	var needle_target = lerp(-28.0, 105.0, speed)
	$RedGaugeNeedleSprite.rotation_degrees = lerp(
		$RedGaugeNeedleSprite.rotation_degrees,
		needle_target,
		0.05)




	
func show_airtime(air_time: float):
	$"air-time".show()
	$"air-time".text = "AIR TIME\n +" + str(air_time)
	coins_collected += 10 * air_time
	%Label.text = str(coins_collected)

func hide_airtime():
	$"air-time".hide()

func flip_reward(text: String):
	coins_collected += 500
	total_flip += 1
	$won/flip.text = str(total_flip)
	%Label.text = str(coins_collected)
	$flip.text = text
	$flip.show()
	await get_tree().create_timer(2.0).timeout
	$flip.hide()
	
	



func _on_pause_pressed() -> void:
	$click.play()
	$pause/menu.show()
	$pause/exit.show()
	$pause/Restart.show()
	$pause/Screenshot20261124184149.show()
	$pause/cross.show()
	get_tree().paused = true
	
func pause_menu_hide():
	$pause/menu.hide()
	$pause/exit.hide()
	$pause/Restart.hide()
	$pause/Screenshot20261124184149.hide()
	$pause/cross.hide()
	

func _on_cross_pressed() -> void:
	pause_menu_hide()
	get_tree().paused = false
	$click.play()
	


func _on_restart_pressed() -> void:
	$click.play()
	get_tree().reload_current_scene()
	

func _on_exit_pressed() -> void:
	$click.play()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scene/main.tscn")
	

func _on_restart_mouse_entered() -> void:
	$hover.play()


func _on_cross_mouse_entered() -> void:
	$hover.play()


func _on_exit_mouse_entered() -> void:
	$hover.play()
	
func dead(cause: String):
	print(speed)
	while speed >= 0.3:
		await get_tree().process_frame
	
	print(speed)
	$dead.show()
	$dead/cause.text = cause
	$dead/coins.text = "COINS : " + str(coins_collected)
	print("done")
	if cause == "Neck Broken":
		await get_tree().create_timer(1.0).timeout
		get_tree().paused = true

func won():
	$won.show()
	fuel_drain = 0
	await get_tree().create_timer(2.0).timeout
	$"won/reward player".play("reward play")
	Global.save_coin(coins_collected)
	$won/time.text = "%02d:%02d" % [int(time / 60), int(time) % 60]
	$won/VictoryScreen1.show()
	$won/VictoryScreen.show()
	$won/Screenshot20261124184149.show()
