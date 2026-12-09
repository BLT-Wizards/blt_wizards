extends Node2D
@onready var attack_card_scene: PackedScene = preload("res://Scenes/Cards/attack_card.tscn")
@onready var defend_card_scene: PackedScene = preload("res://Scenes/Cards/defend_card.tscn")
@onready var hand: Hand = $CanvasLayer/Hand


func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float):
	pass


func _on_deck_pressed() -> void:
	var random_card: int = randi() % 2
	if (random_card == 0):
		var attack_card = attack_card_scene.instantiate()
		hand.add_card(attack_card)
	if (random_card == 1):
		var defend_card = defend_card_scene.instantiate()
		hand.add_card(defend_card)
