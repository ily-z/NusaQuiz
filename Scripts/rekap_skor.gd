extends Control

@onready var score_line_label = $ScoreLine/Label        # Total skor
@onready var score_red_label = $ScoreRed/Label          # Salah
@onready var score_green_label = $ScoreGreen/Label      # Benar
@onready var btn_mulai_ulang = $Control/"mulai ulang"   # Tombol Mulai Ulang
@onready var btn_home = $Control/"pilihan daerah"                   # Tombol Home

func _ready():
	_tampilkan_skor()
	btn_mulai_ulang.pressed.connect(_on_mulai_ulang_pressed)
	btn_home.pressed.connect(_on_home_pressed)


func _tampilkan_skor():
	if Global.skor_per_daerah.is_empty():
		score_line_label.text = "Belum ada data skor!"
		score_red_label.text = "Salah: 0"
		score_green_label.text = "Benar: 0"
		return

	# Hitung total benar & salah dari semua daerah
	var total_benar = 0
	var total_salah = 0

	for daerah in Global.skor_per_daerah.keys():
		var data = Global.skor_per_daerah[daerah]
		total_benar += data["benar"]
		total_salah += data["salah"]

	var total_soal = total_benar + total_salah

	# Tampilkan ke label
	score_green_label.text = "Benar: %d" % total_benar
	score_red_label.text = "Salah: %d" % total_salah
	score_line_label.text = "Total Skor: %d / %d" % [total_benar, total_soal]


func _on_mulai_ulang_pressed():
	Global.reset_skor()
	get_tree().change_scene_to_file("res://Scenes/pilihan_daerah.tscn")


func _on_home_pressed():
	get_tree().change_scene_to_file("res://Scenes/RekapPerDaerah.tscn")
