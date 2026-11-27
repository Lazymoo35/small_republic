class_name Faction
extends RefCounted

enum Mood {SUPPORTIVE, OPPORTUNISTIC, HOSTILE}

var title: String
var support: int

func _init(new_title: String, new_support: int) -> void:
	title = new_title
	support = new_support

func mood() -> Mood:
	if support <= 30:
		return Mood.HOSTILE
	elif support <= 60:
		return Mood.OPPORTUNISTIC
	else:
		return Mood.SUPPORTIVE

func faction_mood() -> String:
	match mood():
		Mood.HOSTILE:
			return "Hostile"
		Mood.OPPORTUNISTIC:
			return "Opportunistic"
		Mood.SUPPORTIVE:
			return "Supportive"
		_:
			return "Uncertain"
