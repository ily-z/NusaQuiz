extends Control

## ===================================================================
## Pengaturan Kuis
## ===================================================================
# Ini tetap sama, kamu bisa atur di Inspector untuk tes
@export var id_kuis_to_load = 1 

## ===================================================================
## Variabel Internal Kuis
## ===================================================================
var all_questions = [] # Akan diisi dengan data soal yang sudah diproses
var current_question_index = 0
var score = 0
var buttons = []
var answer_labels = []

## ===================================================================
## Preload Tekstur Karakter (Sesuai Path Barumu)
## ===================================================================
@onready var texture_idle = preload("res://assets/ChatGPT Image 7 Okt 2025, 12.09.56.png")
@onready var texture_correct = preload("res://assets/punch-removebg-preview.png")
@onready var texture_wrong = preload("res://assets/sedih-removebg-preview.png")

## ===================================================================
## Referensi Node (Sesuai Path Barumu)
## ===================================================================
@onready var label_soal = $soal 
@onready var button_a = $BUTTON_A
@onready var button_b = $BUTTON_B
@onready var button_c = $BUTTON_C
@onready var button_d = $BUTTON_D
@onready var label_jawaban_a = $BUTTON_A/JawabanA
@onready var label_jawaban_b = $BUTTON_B/JawabanB
@onready var label_jawaban_c = $BUTTON_C/JawabanC
@onready var label_jawaban_d = $BUTTON_D/JawabanD
@onready var character_sprite = $TextureRect
@onready var btn_home = $home
@onready var progress_bar = $ProgressBar

## ===================================================================
## Fungsi Bawaan Godot
## ===================================================================
func _ready():
	# 1. Kelompokkan node UI ke dalam array
	buttons = [button_a, button_b, button_c, button_d]
	answer_labels = [label_jawaban_a, label_jawaban_b, label_jawaban_c, label_jawaban_d]

	# 2. Hubungkan sinyal 'pressed'
	for button in buttons:
		button.pressed.connect(_on_answer_selected.bind(button))
		
	# 3. Atur Label Soal agar bisa wrap
	label_soal.autowrap_mode = TextServer.AUTOWRAP_WORD

	# 4. Atur tekstur awal karakter
	character_sprite.texture = texture_idle

	# 5. Muat data kuis
	_load_quiz_data() 

	# 6. Tampilkan soal pertama
	if not all_questions.is_empty():
		_display_question(current_question_index)
	else:
		label_soal.text = "Gagal memuat soal untuk Kuis ID: %s" % id_kuis_to_load
		print("Error: Tidak ada soal yang dimuat. Periksa 'id_kuis_to_load' dan Database.")
		_hide_all_buttons()

	# ✅ Koneksi tombol Home dipindah ke luar if-else agar selalu aktif
	btn_home.pressed.connect(_on_home_pressed)

	# ✅ Inisialisasi Progress Bar
	if not all_questions.is_empty():
		progress_bar.max_value = all_questions.size()
		progress_bar.value = 0
	else:
		progress_bar.max_value = 1
		progress_bar.value = 0

## ===================================================================
## REVISI BESAR: Logika Pemuatan Data
## ===================================================================
func _load_quiz_data():
	all_questions.clear()

	var soal_list = Database.get_soal_by_kuis(id_kuis_to_load)
	if soal_list.is_empty():
		print("Tidak ada soal ditemukan untuk kuis ID: ", id_kuis_to_load)
		return

	for soal in soal_list:
		var soal_id = soal.id_soal
		var soal_text = soal.teks_soal
		var pembahasan = soal.pembahasan
		
		var jawaban_list = Database.get_jawaban_by_soal(soal_id)
		jawaban_list.shuffle()
		
		all_questions.append({
			"soal_text": soal_text,
			"pembahasan": pembahasan,
			"pilihan": jawaban_list
		})

	all_questions.shuffle()

## ===================================================================
## Logika Permainan (Game Logic)
## ===================================================================
func _display_question(index: int):
	var question = all_questions[index]
	label_soal.text = question.soal_text
	
	var choices = question.pilihan
	
	for i in range(buttons.size()):
		if i < choices.size():
			var choice_data = choices[i]
			answer_labels[i].text = choice_data.teks_jawaban
			buttons[i].visible = true
			answer_labels[i].visible = true
			buttons[i].set_meta("is_correct", choice_data.is_benar == 1)
		else:
			buttons[i].visible = false
			answer_labels[i].visible = false

func _on_answer_selected(button_pressed: TextureButton):
	_set_buttons_disabled(true)
	var is_correct = button_pressed.get_meta("is_correct", false)
	
	if is_correct:
		print("JAWABAN BENAR!")
		score += 1
		character_sprite.texture = texture_correct
	else:
		print("JAWABAN SALAH!")
		character_sprite.texture = texture_wrong
	
	print("Skor saat ini: ", score)
	await get_tree().create_timer(1.0).timeout
	_next_question()

func _next_question():
	current_question_index += 1
	progress_bar.value = current_question_index
	
	if current_question_index < all_questions.size():
		character_sprite.texture = texture_idle
		_display_question(current_question_index)
		_set_buttons_disabled(false)
	else:
		_end_quiz()

func _end_quiz():
	label_soal.text = "Kuis Selesai! Skor Anda: %s / %s" % [score, all_questions.size()]
	_hide_all_buttons()
	print("Kuis Selesai!")

	var nama = Global.daerah_terpilih
	var jumlah_benar = score
	var jumlah_salah = all_questions.size() - score

	Global.skor_per_daerah[nama] = {
		"benar": jumlah_benar,
		"salah": jumlah_salah
	}

	print("Skor untuk", nama, "tersimpan:", Global.skor_per_daerah[nama])

	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://Scenes/rekap_skor.tscn")

## ===================================================================
## Fungsi Pembantu
## ===================================================================
func _set_buttons_disabled(disabled: bool):
	for button in buttons:
		button.disabled = disabled

func _hide_all_buttons():
	for i in range(buttons.size()):
		buttons[i].visible = false
		answer_labels[i].visible = false

## ===================================================================
## Tombol Home
## ===================================================================
func _on_home_pressed():
	print("Tombol Home ditekan, kembali ke Main Menu...")
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
