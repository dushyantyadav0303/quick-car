extends Node

var total_coins: int = 0

func save_coin(amount: int) -> void:
	total_coins += amount
	print(total_coins)
