class_name Region
extends RefCounted

var title: String
var seats: int
var support: float

func _init(new_title: String, new_seats: int, new_support: float) -> void:
	title = new_title
	seats = new_seats
	support = new_support

func is_won() -> bool:
	return support >= 50.0
