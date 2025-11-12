# File: Scripts/pilihan_daerah.gd
extends Control

@onready var btn_kembali = $TombolKembali

@onready var btn_sumatera = $PetaContainer/TitikSumatera
@onready var btn_jawa = $PetaContainer/TitikJawa
@onready var btn_kalimantan = $PetaContainer/TitikKalimantan
@onready var btn_sulawesi = $PetaContainer/TitikSulawesi
@onready var btn_papua = $PetaContainer/TitikPapua
@onready var btn_bali = $PetaContainer/TitikBali
@onready var btn_nusa_tenggara = $PetaContainer/TitikNusaTenggara
@onready var btn_maluku = $PetaContainer/TitikMaluku
@onready var btn_banten = $PetaContainer/TitikBanten
@onready var btn_yogyakarta = $PetaContainer/TitikYogyakarta

func _ready():
	btn_kembali.pressed.connect(_on_btn_kembali_pressed)

	btn_sumatera.pressed.connect(func(): _on_daerah_pressed("Sumatera", 1))
	btn_jawa.pressed.connect(func(): _on_daerah_pressed("Jawa", 2))
	btn_kalimantan.pressed.connect(func(): _on_daerah_pressed("Kalimantan", 3))
	btn_sulawesi.pressed.connect(func(): _on_daerah_pressed("Sulawesi", 4))
	btn_papua.pressed.connect(func(): _on_daerah_pressed("Papua", 5))
	btn_bali.pressed.connect(func(): _on_daerah_pressed("Bali", 6))
	btn_nusa_tenggara.pressed.connect(func(): _on_daerah_pressed("Nusa Tenggara", 7))
	btn_maluku.pressed.connect(func(): _on_daerah_pressed("Maluku", 8))
	btn_banten.pressed.connect(func(): _on_daerah_pressed("Banten", 9))
	btn_yogyakarta.pressed.connect(func(): _on_daerah_pressed("Yogyakarta", 10))


func _on_btn_kembali_pressed():
	print("Kembali ke Menu Utama...")
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")


func _on_daerah_pressed(nama_daerah: String, id_kuis: int):
	print("Tombol daerah '%s' ditekan!" % nama_daerah)

	# Simpan ke Global
	Global.daerah_terpilih = nama_daerah
	Global.id_kuis_terpilih = id_kuis  # 🔹 untuk dikirim ke scene kuis

	# Pindah ke scene deskripsi daerah
	get_tree().change_scene_to_file("res://Scenes/deskripsi_daerah.tscn")
