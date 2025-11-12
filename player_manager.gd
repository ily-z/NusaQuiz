extends Node

var player_names = []
var current_player = ""

func _ready():
	load_players()

# Tambah player baru
func add_player(name: String) -> bool:
	name = name.strip_edges()
	if name == "":
		return false
	if name not in player_names:
		player_names.append(name)
		save_players()
	current_player = name
	return true

# Pilih player lama
func select_player(name: String) -> bool:
	if name in player_names:
		current_player = name
		save_players()
		return true
	return false

# Simpan ke file
func save_players():
	var file = FileAccess.open("user://players.save", FileAccess.WRITE)
	var data = {"players": player_names, "current": current_player}
	file.store_var(data)
	file.close()

# Load dari file
func load_players():
	if FileAccess.file_exists("user://players.save"):
		var file = FileAccess.open("user://players.save", FileAccess.READ)
		var data = file.get_var()
		file.close()
		player_names = data.get("players", [])
		current_player = data.get("current", "")
		
		
