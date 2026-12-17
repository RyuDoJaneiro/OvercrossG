extends Node

@export var player1: CharacterManager
@export var player2: CharacterManager
@export var player3: CharacterManager
@export var player4: CharacterManager

@export var label1: Label
@export var label2: Label

func _ready() -> void:
	label1.name = player1.char_data.name
	label2.name = player2.char_data.name

func _process(_delta: float) -> void:
	label1.text = "%.1f" % player1.combat_data.percentage + "%"
	label2.text = "%.1f" % player2.combat_data.percentage + "%"
