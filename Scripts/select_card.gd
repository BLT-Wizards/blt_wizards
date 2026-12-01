@tool
class_name SelectCard extends Node2D

@export var s_card_name: String = "Card Name"
@export var s_card_description: String = "Card Description"
@export var s_card_cost: int = 1
@export var s_card_image: Sprite2D

@onready var s_cost_lbl: Label = $CostDisplay/CostDisplayLbl
@onready var s_name_lbl: Label = $SelectCardName/NameLbl
@onready var s_description_lbl: Label = $CardDiscription

# Called when the node enters the scene tree for the first time.
func _ready():
	set_card_values(s_card_cost, s_card_name, s_card_description)

func set_card_values(_cost: int, _name: String, _description: String):
	s_card_name = _name
	s_card_cost = _cost
	s_card_description = _description
	
	_update_graphics()

func _update_graphics():
	if s_cost_lbl.get_text() != str(s_card_cost):
		s_cost_lbl.set_text(str(s_card_cost))
	if s_name_lbl.get_text() != s_card_name:
		s_name_lbl.set_text(s_card_name)
	if s_description_lbl.get_text() != s_card_description:
		s_description_lbl.set_text(s_card_description)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	_update_graphics()
