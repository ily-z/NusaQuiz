
extends Node
# Database v2 access helpers for NusaQuiz (SQLite + JSON fallback).
var data_path = "res://data/"
var db_path = "res://nusaquiz_v2.db"
# If using SQLite plugin, set 'use_sqlite' true and ensure plugin is installed.
#var use_sqlite := false
#var sqlite: SQLite = null
#
#func _init():
	## attempt to initialize sqlite if available
	#if use_sqlite:
		## expects a SQLite object (godot-sqlite plugin)
		#sqlite = SQLite.new()
		#sqlite.path = db_path
		#if not sqlite.open_db():
			#push_error("Failed to open SQLite DB at %s" % db_path)
			#sqlite = null

# JSON helper (fallback)
func _load_json(fname: String) -> Variant:
	var f = FileAccess.open(data_path + fname, FileAccess.READ)
	if f:
		var txt = f.get_as_text()
		return JSON.parse_string(txt)
	return null

# SQLite helpers (if plugin used)
#func _sqlite_query(sql: String) -> Array:
	#if sqlite == null:
		#push_error("SQLite not initialized. Set use_sqlite = true and ensure plugin is available.")
		#return []
	#var res = sqlite.query(sql)
	#return res

# High-level functions
func get_daerahs() -> Array:
	#if use_sqlite and sqlite:
		#return _sqlite_query("SELECT * FROM Daerah;")
	var r = _load_json("daerah.json")
	return r

func get_kategoris() -> Array:
	#if use_sqlite and sqlite:
		#return _sqlite_query("SELECT * FROM Kategori;")
	return _load_json("kategori.json")

func get_kuis_by_daerah(id_daerah: int) -> Array:
	#if use_sqlite and sqlite:
		#return _sqlite_query("SELECT * FROM Kuis WHERE id_daerah_fk=%d;" % id_daerah)
	var all = _load_json("kuis.json")
	return all.filter(func(k): return k["id_daerah_fk"] == id_daerah)

func get_kuis_by_kategori(id_kategori: int) -> Array:
	#if use_sqlite and sqlite:
		#return _sqlite_query("SELECT * FROM Kuis WHERE id_kategori_fk=%d;" % id_kategori)
	var all = _load_json("kuis.json")
	return all.filter(func(k): return k["id_kategori_fk"] == id_kategori)

func get_soal_by_kuis(id_kuis: int) -> Array:
	#if use_sqlite and sqlite:
		#return _sqlite_query("SELECT * FROM Soal WHERE id_kuis_fk=%d;" % id_kuis)
	var all = _load_json("soal.json")
	return all.filter(func(s): return s["id_kuis_fk"] == id_kuis)

func get_jawaban_by_soal(id_soal: int) -> Array:
	#if use_sqlite and sqlite:
		#return _sqlite_query("SELECT * FROM Jawaban WHERE id_soal_fk=%d;" % id_soal)
	var all = _load_json("jawaban.json")
	return all.filter(func(j): return j["id_soal_fk"] == id_soal)

func add_player(nama: String) -> Dictionary:
	#if use_sqlite and sqlite:
		#var sql = "INSERT INTO Player (nama_player) VALUES ('%s');" % nama.replace("'", "''")
		#sqlite.query(sql)
		#return {"id_player": sqlite.get_last_insert_rowid()}
	var players = _load_json("player.json")
	var new_id = 1
	if players.size() > 0:
		new_id = players[-1]["id_player"] + 1
	var p = {"id_player": new_id, "nama_player": nama, "created_at": ""}
	players.append(p)
	var f = FileAccess.open(data_path + "player.json", FileAccess.WRITE)
	f.store_string(JSON.stringify(players, "\t"))
	f.close()
	return p

func record_score(id_player: int, id_kuis: int, nilai: int) -> Dictionary:
	#if use_sqlite and sqlite:
		#var sql = "INSERT INTO Skor (id_player_fk, id_kuis_fk, nilai) VALUES (%d,%d,%d);" % [id_player, id_kuis, nilai]
		#sqlite.query(sql)
		#return {"id_skor": sqlite.get_last_insert_rowid()}
	var skor_all = _load_json("skor.json")
	var new_id = 1
	if skor_all.size() > 0:
		new_id = skor_all[-1]["id_skor"] + 1
	var rec = {"id_skor": new_id, "id_player_fk": id_player, "id_kuis_fk": id_kuis, "nilai": nilai, "tanggal_main": ""}
	skor_all.append(rec)
	var f = FileAccess.open(data_path + "skor.json", FileAccess.WRITE)
	f.store_string(JSON.stringify(skor_all, "\t"))
	f.close()
	return rec

func get_top_scores(limit: int = 10) -> Array:
	#if use_sqlite and sqlite:
		#return _sqlite_query("SELECT s.id_skor, p.nama_player, k.judul_kuis, s.nilai, s.tanggal_main FROM Skor s JOIN Player p ON s.id_player_fk=p.id_player JOIN Kuis k ON s.id_kuis_fk=k.id_kuis ORDER BY s.nilai DESC LIMIT %d;" % limit)
	var skor_all = _load_json("skor.json")
	var players = _load_json("player.json")
	var kuis = _load_json("kuis.json")
	# build mapping
	var mp_player = {}
	for p in players:
		mp_player[p["id_player"]] = p["nama_player"]
	var mp_kuis = {}
	for k in kuis:
		mp_kuis[k["id_kuis"]] = k["judul_kuis"]
	skor_all.sort_custom(func(a,b): return b["nilai"] - a["nilai"])
	var out = []
	for i in range(min(limit, skor_all.size())):
		var s = skor_all[i]
		out.append({"id_skor": s["id_skor"], "nama_player": mp_player.get(s["id_player_fk"], ""), "judul_kuis": mp_kuis.get(s["id_kuis_fk"], ""), "nilai": s["nilai"], "tanggal_main": s.get("tanggal_main","")})
	return out
