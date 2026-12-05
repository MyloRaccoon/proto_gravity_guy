extends Area2D

@onready var teleporter_2: Area2D = $"../Teleporter2"
@onready var coin_slots: Array[Sprite2D] = [
	$"../CoinSlot",
	$"../CoinSlot2",
	$"../CoinSlot3",
	$"../CoinSlot4"
]

func _ready() -> void:
	if Global.hubTeleporter:
		teleporter_2.enable()
		for coin_slot in coin_slots:
			coin_slot.modulate = Color8(255, 255, 255, 255)

func _on_body_entered(body: Node2D) -> void:
	if body is Player and Global.coin_switchs.size() == 4 and not Global.hubTeleporter:
		Global.hubTeleporter = true
		Global.player.can_play = false
		Global.player.camera_2d.set_target(teleporter_2)
		Global.player.camera_2d.smooth_speed = 3000
		await get_tree().create_timer(0.5).timeout
		
		for coin in Global.get_coins():
			coin.target = coin_slots[coin.index - 1]
			coin.index = 0
			
		await get_tree().create_timer(0.5).timeout
		
		teleporter_2.enable(0.1)
		
		await get_tree().create_timer(0.5).timeout
		Global.player.camera_2d.reset_taret()
		await get_tree().create_timer(0.3).timeout
		Global.player.camera_2d.smooth_speed = 300
		Global.player.can_play = true
