class_name PolicyButton
extends Button

signal policy_chosen(policy: String)

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	policy_chosen.emit(text)
