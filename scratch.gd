extends Node

var factions: Array[Faction] = [
	Faction.new("Conservative", 60),
	Faction.new("Liberal", 30),
]

func _ready() -> void:
	var game := GameState.new()
	add_child(game)
	for turn in 5:
		game.next_turn()
	print("Treasury: " + str(game.get_stat(game.Stat.TREASURY)) + "\nTurn: " + str(game.turn))

#func _ready() -> void:
	#factions[0].support = 70
	#for faction in factions:
		#print(faction.title + "'s support is: " + str(faction.support) + "%\n" + "The stance is: " + faction.mood() )
	#print(Faction.Mood)
	

#func _ready() -> void:
	#for region: Region in regions:
		#if region.is_won():
			#seats_won += region.seats
	#print("Seats won: ", seats_won)    # Seats won: 3
