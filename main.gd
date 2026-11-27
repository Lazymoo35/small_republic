extends Control

@onready var end_turn_button: Button = %EndTurnButton
@onready var treasury_row: StatRow = %TreasuryRow
@onready var treasury_label: Label = %TreasuryLabel
@onready var turn_label: Label = %TurnLabel
@onready var news_text: RichTextLabel = %NewsText

var factions: Array[Faction] = []

var turn: int = 1
@export var treasury: int = 1000
const SEASONS: Array[String] = ["Spring", "Summer", "Autumn", "Winter"]
const START_YEAR := 2004

signal turn_ended(turn_number: int)

func _ready() -> void:
	print("Main is ready")
	end_turn_button.pressed.connect(_on_end_turn_button_pressed)
	_policy_button()
	_show_date()
	_show_treasury()
	factions = [
		Faction.new("Military", 50),
		Faction.new("Nationalist", 70),
		Faction.new("Communist", 20)
		]
	_headline_appendition(_nation_report())
	
func _on_end_turn_button_pressed() -> void:
	turn_ended.emit(turn)
	turn += 1
	treasury -= 10
	_show_date()
	_show_treasury()
	_treasury_warning()
	if (turn - 1) % 4 == 0:
		_headline_appendition(_nation_report())


func _policy_button() -> void:
	for button: PolicyButton in %ActionList.get_children():
		button.policy_chosen.connect(_policy_button_pressed)

func _policy_button_pressed(policy: String) -> void:
	_headline_appendition("Turn %d, you enacted %s" % [turn, policy])

func _show_treasury() -> void:
	treasury_row.value_num = treasury
	treasury_label.text = _currency_maker(treasury)

func _show_date() -> void:
	turn_label.text = "Turn " + str(turn) + " · Year "+ _show_year() + " · " + _season_calc(turn)

func _show_year() -> String:
	return _year_calc(START_YEAR, turn)

func _currency_maker(value: int) -> String:
	return "$" + str(value)

func _season_calc(turn_num: int) -> String:
	return SEASONS[(turn_num - 1) % 4]

func _year_calc(year_num: int, turn_num: int) -> String:
	return str(year_num + (turn_num - 1) / 4)

func _treasury_warning() -> void:
	if treasury <= 0:
		_headline_appendition("CRISIS: Your state budget is spent, consider taking a loan or raising tax!")
	elif treasury <= 50:
		_headline_appendition("WARNING: Your state budget is nearing depletion, consider cutting spending or raising tax!")
	else:
		_headline_appendition("Your budget is within spending plan")

func _headline_appendition(message: String) -> void:
	news_text.append_text("\n\n" + message)

func _nation_report() -> String:
	var text := "STATE OF THE NATION, " + _show_year()
	text += "\nTreasury: " +  _currency_maker(treasury)
	for faction: Faction in factions:
		text += "\n%s is %s (%d)" % [faction.title, faction.faction_mood(), faction.support]
	text += "\nStrongest supporter: " + _strongest_supporter()
	var count: Dictionary[Faction.Mood, int] = {}
	for m in Faction.Mood.values():
		count[m] = 0
	for f in factions:
		count[f.mood()] += 1
	var parts: Array[String] = []
	for m in count:
		parts.append("%s %d" % [Faction.Mood.keys()[m], count[m]])
	text += "\n" + " · ".join(parts)
	return text

func _strongest_supporter() -> String:
	var strongest_supporter: Faction = factions[0]
	for f: Faction in factions:
		if f.support > strongest_supporter.support:
			strongest_supporter = f
	return strongest_supporter.title
