extends Node2D

@onready var logo = $logo
@onready var maskot = $maskot
@onready var btn_mulai = $Control/BtnMulai
@onready var btn_petunjuk = $Control/BtnPetunjuk
@onready var btn_keluar = $Control/BtnKeluar
@onready var input_nama = $Control/InputNama
@onready var btn_simpan_nama = $Control/BtnSimpanNama
@onready var dropdown_nama = $Control/DropdownNama
@onready var btn_pilih_nama = $Control/BtnPilihNama
@onready var lbl_info = $Control/LblInfo


func _ready():
	# Connect event tombol
	btn_mulai.gui_input.connect(_on_mulai_input)
	btn_petunjuk.gui_input.connect(_on_petunjuk_input)
	btn_keluar.gui_input.connect(_on_keluar_input)

	# Jalankan animasi intro + tombol
	play_intro_animation()
	play_button_intro()
	start_button_idle_animation(btn_mulai)
	start_button_idle_animation(btn_petunjuk)
	start_button_idle_animation(btn_keluar)
	
	_refresh_dropdown()
	_update_info()


# -------------------------
# ✨ ANIMASI INTRO LOGO & MASKOT
# -------------------------
func play_intro_animation():
	var tween = create_tween()
	logo.modulate.a = 0.0
	logo.position.y = -50
	tween.tween_property(logo, "modulate:a", 1.0, 0.8)
	tween.parallel().tween_property(logo, "position:y", 50, 0.8)

	var tween2 = create_tween()
	maskot.position.x = -300
	tween2.tween_property(maskot, "position:x", 30, 1.0)


# -------------------------
# 🎬 ANIMASI TOMBOL MUNCUL
# -------------------------
func play_button_intro():
	# Semua tombol mulai transparan dan agak ke bawah
	for button in [btn_mulai, btn_petunjuk, btn_keluar]:
		button.modulate.a = 0.0
		button.position.y += 50

	# Animasikan muncul satu per satu
	var delay = 0.2
	for button in [btn_mulai, btn_petunjuk, btn_keluar]:
		var tween = create_tween().set_parallel(false)
		tween.tween_interval(delay)
		tween.tween_property(button, "modulate:a", 1.0, 0.4)\
			.set_trans(Tween.TRANS_SINE)\
			.set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(button, "position:y", button.position.y - 50, 0.4)\
			.set_trans(Tween.TRANS_BACK)\
			.set_ease(Tween.EASE_OUT)
		delay += 0.2


# -------------------------
# 💗 ANIMASI IDLE (BREATHING)
# -------------------------
func start_button_idle_animation(button):
	var tween = create_tween().set_loops()
	tween.tween_property(button, "scale", Vector2(1.05, 1.05), 1.2)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(button, "scale", Vector2(1.0, 1.0), 1.2)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)


# -------------------------
# 🖱️ ANIMASI SAAT DIKLIK
# -------------------------
func _animate_button_click(button):
	var tween = create_tween()
	tween.tween_property(button, "scale", Vector2(0.9, 0.9), 0.08)\
		.set_trans(Tween.TRANS_QUAD)
	tween.tween_property(button, "scale", Vector2(1.1, 1.1), 0.2)\
		.set_trans(Tween.TRANS_ELASTIC)\
		.set_ease(Tween.EASE_OUT)
	
	# Tambahan efek flash
	var tween2 = create_tween()
	var original_color = button.modulate
	tween2.tween_property(button, "modulate", Color(1.2, 1.2, 1.2), 0.1)
	tween2.tween_property(button, "modulate", original_color, 0.2)


# -------------------------
# 🕹️ AKSI TOMBOL
# -------------------------
func _on_mulai_input(event):
	#if event is InputEventMouseButton and event.pressed:
		#_animate_button_click(btn_mulai)
		#print("▶️ Tombol Mulai ditekan!")
		#
		## --- INI ADALAH BARIS YANG SAYA TAMBAHKAN ---
		## Baris ini akan memuat scene pilihan daerah Anda.
		#get_tree().change_scene_to_file("res://Scenes/pilihan_daerah.tscn")
		## -------------------------------------------
	if event is InputEventMouseButton and event.pressed:
		_animate_button_click(btn_mulai)
		print("▶️ Tombol Mulai ditekan!")

		if PlayerManager.current_player == "":
			lbl_info.text = "⚠️ Masukkan atau pilih nama dulu!"
			return

		get_tree().change_scene_to_file("res://Scenes/pilihan_daerah.tscn")


func _on_petunjuk_input(event):
	if event is InputEventMouseButton and event.pressed:
		_animate_button_click(btn_petunjuk)
		print("ℹ️ Tombol Petunjuk ditekan!")
		# TODO: Ganti ini untuk membuka scene petunjuk
		# get_tree().change_scene_to_file("res://scenes/instructions.tscn") 

func _on_keluar_input(event):
	if event is InputEventMouseButton and event.pressed:
		_animate_button_click(btn_keluar)
		print("❌ Keluar game")
		get_tree().quit()
func _refresh_dropdown():
	dropdown_nama.clear()
	for name in PlayerManager.player_names:
		dropdown_nama.add_item(name)
	if PlayerManager.current_player != "":
		var idx = PlayerManager.player_names.find(PlayerManager.current_player)
		if idx != -1:
			dropdown_nama.select(idx)

func _update_info():
	if PlayerManager.current_player != "":
		lbl_info.text = "Player aktif: " + PlayerManager.current_player
	else:
		lbl_info.text = "Belum ada player aktif."

func _on_btn_simpan_nama_pressed():
	var name = input_nama.text.strip_edges()
	if PlayerManager.add_player(name):
		lbl_info.text = "Nama disimpan: " + name
		_refresh_dropdown()
	else:
		lbl_info.text = "Nama tidak boleh kosong!"

func _on_btn_pilih_nama_pressed():
	var selected = dropdown_nama.get_selected_id()
	if selected == -1:
		lbl_info.text = "Pilih nama dari daftar!"
		return
	var nama_terpilih = dropdown_nama.get_item_text(selected)
	if PlayerManager.select_player(nama_terpilih):
		lbl_info.text = "Ganti ke player: " + nama_terpilih
