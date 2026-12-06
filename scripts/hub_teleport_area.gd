extends Area2D

@onready var teleporter_2: Area2D = $"../Teleporter2"
@onready var coin_slots: Array[Sprite2D] = [
	$"../CoinSlot",
	$"../CoinSlot2",
	$"../CoinSlot3",
	$"../CoinSlot4"
]

func _ready() -> void:
	for i in range(Global.hubTeleporter):
		coin_slots[i].modulate = Color8(0, 255, 255, 255)
	if Global.hubTeleporter >= 4:
		teleporter_2.enable()
			

func _on_body_entered(body: Node2D) -> void:
	if body is Player and Global.hubTeleporter < 4:
		var coins = Global.get_coins()
		if coins.size() <= 0: return
		
		Global.player.can_play = false
		Global.player.camera_2d.set_target(teleporter_2)
		Global.player.camera_2d.smooth_speed = 3000
		await get_tree().create_timer(0.5).timeout
		
		var coins_to_remove = []
		var slots_to_color = []
		for coin in coins:
			var coin_slot = coin_slots[Global.hubTeleporter]
			coin.target = coin_slot
			coin.index = 0
			coins_to_remove.append(coin)
			slots_to_color.append(coin_slot)
			Global.hubTeleporter += 1
		
		if Global.hubTeleporter >= 4:
			await get_tree().create_timer(0.5).timeout
			teleporter_2.enable(0.1)
		
		await get_tree().create_timer(0.5).timeout
		Global.player.camera_2d.reset_taret()
		await get_tree().create_timer(0.3).timeout
		Global.player.camera_2d.smooth_speed = 300
		Global.player.can_play = true
		
		for coin_slot in slots_to_color:
			coin_slot.modulate = Color8(0, 255, 255, 255)
		for coin in coins_to_remove:
			coin.queue_free()
