extends Control

@onready var game_state: GameState = %GameState

# Nodes in the tree
@onready var end_turn_button: Button = %EndTurnButton
@onready var treasury_label: Label = %TreasuryLabel
@onready var turn_label: Label = %TurnLabel
@onready var news_text: RichTextLabel = %NewsText

# Stats Rows
@onready var rows: Dictionary[GameState.Stat, StatRow] = {
	GameState.Stat.TREASURY: %TreasuryRow,
	GameState.Stat.APPROVAL: %ApprovalRow,
	GameState.Stat.STABILITY: %StabilityRow
} # This is a look up table

const SEASONS: Array[String] = ["Spring", "Summer", "Autumn", "Winter"]
const START_YEAR := 2004

func _ready() -> void:
	print("Main is ready")
	end_turn_button.pressed.connect(_on_end_turn_button_pressed)
	game_state.turn_ended.connect(_update_turn)
	game_state.stat_changed.connect(_update_stat)
	for stat in rows:
		_update_stat(stat, game_state.get_stat(stat))
	_show_date()
	_policy_button()
	_headline_appendition(_nation_report())
	
func _on_end_turn_button_pressed() -> void:
	game_state.next_turn()

func _update_turn(turn_num: int) -> void:
	_show_date()
	_treasury_warning()
	if (turn_num) % 4 == 0:
		_headline_appendition(_nation_report())

func _update_stat(stat: GameState.Stat, new_value: int) -> void:
	rows[stat].value_num = new_value
	if stat == GameState.Stat.TREASURY:
		treasury_label.text = _currency_maker(new_value)

func _policy_button() -> void:
	for button: PolicyButton in %ActionList.get_children():
		button.policy_chosen.connect(_policy_button_pressed)

func _policy_button_pressed(policy: String) -> void:
	_headline_appendition("Turn %d, you enacted %s" % [game_state.turn, policy])

func _show_date() -> void:
	turn_label.text = "Turn " + str(game_state.turn) + " · Year "+ _show_year() + " · " + _season_calc(game_state.turn)

func _show_year() -> String:
	return _year_calc(START_YEAR, game_state.turn)

func _currency_maker(value: int) -> String:
	return "$" + str(value)

func _season_calc(turn_num: int) -> String:
	return SEASONS[(turn_num - 1) % 4]

func _year_calc(year_num: int, turn_num: int) -> String:
	@warning_ignore("integer_division")
	return str(year_num + (turn_num - 1) / 4)

func _treasury_warning() -> void:
	if game_state.get_stat(GameState.Stat.TREASURY) <= 0:
		_headline_appendition("CRISIS: Your state budget is spent, consider taking a loan or raising tax!")
	elif game_state.get_stat(GameState.Stat.TREASURY) <= 500:
		_headline_appendition("WARNING: Your state budget is nearing depletion, consider cutting spending or raising tax!")
	else:
		_headline_appendition("Your budget is within spending plan")

func _headline_appendition(message: String) -> void:
	news_text.append_text("\n\n" + message)

func _nation_report() -> String:
	var text := "STATE OF THE NATION, " + _show_year()
	text += "\nTreasury: " +  _currency_maker(game_state.get_stat(GameState.Stat.TREASURY))
	for faction: Faction in game_state.factions:
		text += "\n%s is %s (%d)" % [faction.title, faction.faction_mood(), faction.support]
	text += "\nStrongest supporter: " + _strongest_supporter()
	var count: Dictionary[Faction.Mood, int] = {}
	for m: int in Faction.Mood.values():
		count[m] = 0
	for f in game_state.factions:
		count[f.mood()] += 1
	var parts: Array[String] = []
	for m in count:
		parts.append("%s %d" % [Faction.Mood.keys()[m], count[m]])
	text += "\n" + " · ".join(parts)
	return text

func _strongest_supporter() -> String:
	var strongest_supporter: Faction = game_state.factions[0]
	for f: Faction in game_state.factions:
		if f.support > strongest_supporter.support:
			strongest_supporter = f
	return strongest_supporter.title
