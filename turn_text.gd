extends Label

@export var announcer: Node = null

func _ready() -> void:
	announcer.turn_ended.connect(_on_turn_ending)
	self.text = "Last turn ended"

func _on_turn_ending(turn_number: int) -> void:
	self.text = "Last turn ended: " + str(turn_number)
