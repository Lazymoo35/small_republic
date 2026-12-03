class_name GameState
extends Node

enum Stat {TREASURY, APPROVAL, STABILITY}

signal stat_changed(stat: Stat, new_value: int)
signal turn_ended(turn_number: int)

@export var start_treasury := 1000
@export var start_approval := 50
@export var start_stability := 75
@export var end_turn_treasury_upkeep := 100

var _stats: Dictionary[Stat, int] = {}
var turn: int = 1 # Still read only, editable only within GameState
var factions: Array[Faction] = []

func _ready() -> void:
	_stats[Stat.TREASURY] = start_treasury
	_stats[Stat.APPROVAL] = start_approval
	_stats[Stat.STABILITY] = start_stability
	_initialize_factions()

func _initialize_factions() -> void:
		factions = [
		Faction.new("Military", 50),
		Faction.new("Nationalist", 70),
		Faction.new("Communist", 20)
		]

func get_stat(stat: Stat) -> int:
	return _stats[stat]

func change_stat(stat: Stat, amount: int) -> void:
	if stat == Stat.STABILITY or stat == Stat.APPROVAL:
		_stats[stat] = clampi(_stats[stat] + amount, 0, 100)
	else:
		_stats[stat] += amount # TREASURY can go below zero which suggests debt and creates CRISIS, an effect to other stats
	stat_changed.emit(stat, _stats[stat])

func next_turn() -> void:
	change_stat(Stat.TREASURY, -end_turn_treasury_upkeep)
	turn += 1
	turn_ended.emit(turn - 1)
