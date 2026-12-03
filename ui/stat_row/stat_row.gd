class_name StatRow
extends HBoxContainer

var arrow: String = "-"
var _has_value: bool = false
@onready var name_label: Label = %NameLabel
@onready var value_label: Label = %ValueLabel
@onready var trend_label: Label = $TrendLabel

@export var symbol: String = ""
@export var stat_name: String = "stat name"
@export var value_num: int = 0:
	set(new_value):
		if not _has_value:
			arrow = "-"
			_has_value = true
		else:
			arrow = _arrow_decision(value_num, new_value)
		value_num = new_value
		if is_node_ready():
			_refresh()

func _ready() -> void:
	name_label.text = stat_name
	_refresh()
	trend_label.text = "-"

func _refresh() -> void:
	value_label.text = symbol + str(value_num)
	trend_label.text = arrow

func _arrow_decision(old: int, new: int) -> String:
	if old < new:
		return "▲"
	elif old > new:
		return "▼"
	else:
		return "-"
