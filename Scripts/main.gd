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


func _on_button_pressed():
	var defend_card = defend_card_scene.instantiate()
	hand.add_card(defend_card)


func _on_button_2_pressed():
	var attack_card = attack_card_scene.instantiate()
	hand.add_card(attack_card)


func _on_button_3_pressed() -> void:
	$continue.show()
	$continue.disabled=false
	$quit.show()
	$quit.disabled=false
	pass # Replace with function body.


func _on_continue_pressed() -> void:
	$continue.hide()
	$continue.disabled=true
	$quit.hide()
	$quit.disabled=true
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.
