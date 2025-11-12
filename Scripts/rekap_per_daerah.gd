extends Control

@onready var grid = $ScrollContainer/GridContainer
@onready var total_label = $TotalScore
@onready var btn_kembali = $home

# Daftar 10 daerah
var daerah_list = [
	"Sumatera",
	"Jawa",
	"Kalimantan",
	"Sulawesi",
	"Papua",
	"Bali",
	"Nusa Tenggara",
	"Maluku",
	"Banten",
	"Yogyakarta"
]

func _ready():
	_tampilkan_tabel_skor()
	btn_kembali.pressed.connect(_on_btn_kembali_pressed)


# ============================================================
# FUNGSI: Menampilkan tabel skor dengan nilai 1 soal = 1 poin
# ============================================================
func _tampilkan_tabel_skor():
	for child in grid.get_children():
		child.queue_free()

	_tambah_header("Daerah", "Benar", "Salah", "Nilai")

	var total_nilai = 0

	for daerah in daerah_list:
		var benar = 0
		var salah = 0
		var nilai = 0

		if daerah in Global.skor_per_daerah:
			benar = Global.skor_per_daerah[daerah]["benar"]
			salah = Global.skor_per_daerah[daerah]["salah"]

			# ✅ 1 soal = 1 poin, maksimum 10 poin
			nilai = clamp(benar, 0, 10)

		# Tambahkan total keseluruhan
		total_nilai += nilai

		# Tambahkan baris ke tabel
		_tambah_baris(daerah, str(benar), str(salah), str(nilai))

	# Tambahkan baris total di bawah tabel
	_tambah_header("TOTAL", "-", "-", str(total_nilai))
	total_label.text = "Total Skor Keseluruhan: %d / 100" % total_nilai


# ============================================================
# FUNGSI PEMBANTU UNTUK LABEL
# ============================================================
func _tambah_header(c1: String, c2: String, c3: String, c4: String):
	var l1 = Label.new()
	l1.text = c1
	l1.add_theme_color_override("font_color", Color(1, 1, 0)) # kuning

	var l2 = Label.new()
	l2.text = c2
	l2.add_theme_color_override("font_color", Color(0, 1, 0)) # hijau

	var l3 = Label.new()
	l3.text = c3
	l3.add_theme_color_override("font_color", Color(1, 0, 0)) # merah

	var l4 = Label.new()
	l4.text = c4
	l4.add_theme_color_override("font_color", Color(0.6, 0.8, 1)) # biru muda

	grid.add_child(l1)
	grid.add_child(l2)
	grid.add_child(l3)
	grid.add_child(l4)


func _tambah_baris(c1: String, c2: String, c3: String, c4: String):
	var l1 = Label.new(); l1.text = c1
	var l2 = Label.new(); l2.text = c2
	var l3 = Label.new(); l3.text = c3
	var l4 = Label.new(); l4.text = c4
	grid.add_child(l1); grid.add_child(l2); grid.add_child(l3); grid.add_child(l4)


# ============================================================
# FUNGSI TOMBOL KEMBALI
# ============================================================
func _on_btn_kembali_pressed():
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
