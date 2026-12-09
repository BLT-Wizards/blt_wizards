extends Node2D

signal mouse_entered(card: Card)
signal mouse_exited(card: Card)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float):
	pass
	
func highlight():
	$Card.highlight()
	
func unhighlight():
	$Card.unhighlight()

func _on_card_mouse_entered(card: Card):
	mouse_entered.emit(card)
	highlight()


func _on_card_mouse_exited(card: Card):
	mouse_exited.emit(card)
	unhighlight()
