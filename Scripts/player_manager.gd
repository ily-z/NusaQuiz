# res://player_manager.gd
extends Node

var player_names = []   # daftar player yang tersimpan
var current_player = "" # nama player aktif

func _ready():
	load_players()  # otomatis memuat data tersimpan

# Tambah player baru
func add_player(name: String) -> bool:
	name = name.strip_edges()
	if name == "":
		return false
	if name not in player_names:
		player_names.append(name)
	current_player = name
	save_players()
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
	file.store_var(player_names)
	file.store_string(current_player)
	file.close()

# Muat dari file
func load_players():
	if FileAccess.file_exists("user://players.save"):
		var file = FileAccess.open("user://players.save", FileAccess.READ)
		player_names = file.get_var()
		current_player = file.get_as_text()
		file.close()
