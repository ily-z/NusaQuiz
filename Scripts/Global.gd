extends Node

# ============================================================
# 🧭 DATA DASAR GLOBAL
# ============================================================

# Menyimpan nama daerah yang sedang dipilih di scene pilihan_daerah
var daerah_terpilih: String = ""

# Menyimpan ID kuis yang sedang dimainkan (diatur dari pilihan_daerah.gd)
var id_kuis_terpilih: int = 0

# ============================================================
# 🧮 DATA SKOR
# ============================================================

# Menyimpan skor per daerah.
# Contoh:
# {
#   "Jawa": {"benar": 4, "salah": 1},
#   "Bali": {"benar": 3, "salah": 2},
# }
var skor_per_daerah = {}


# ============================================================
# 🧠 FUNGSI UTILITAS GLOBAL
# ============================================================

# Fungsi untuk menghitung total skor benar dari semua daerah
func get_total_score() -> int:
	var total = 0
	for daerah in skor_per_daerah.keys():
		total += skor_per_daerah[daerah]["benar"]
	return total


# Fungsi untuk menghitung total soal yang dijawab (benar + salah)
func get_total_soal() -> int:
	var total = 0
	for daerah in skor_per_daerah.keys():
		var data = skor_per_daerah[daerah]
		total += data["benar"] + data["salah"]
	return total


# Fungsi untuk mereset semua skor (dipanggil ketika "Mulai Ulang")
func reset_skor():
	skor_per_daerah.clear()
	daerah_terpilih = ""
	id_kuis_terpilih = 0
	print("Semua skor direset dan data daerah dikosongkan.")
