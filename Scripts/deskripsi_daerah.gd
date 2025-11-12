# File: Scripts/deskripsi_daerah.gd
# Perbaikan: 'xtends' diubah menjadi 'extends'
extends Control

# --- Deklarasi Node UI ---
# Path ini harus sesuai dengan scene deskripsi_daerah.tscn Anda
@onready var label_judul = $PanelKayu/LabelJudulDaerah
@onready var label_deskripsi = $PanelKayu/LabelDeskripsi
@onready var btn_kembali = $TombolKembali
@onready var btn_lanjut_kuis = $TombolLanjutKuis

# --- Database Deskripsi (Tugas 4.3) ---
var data_deskripsi = {
	"Sumatera": "Sumatera adalah pulau terbesar keenam di dunia, rumah bagi beragam suku dan budaya. Di Aceh, terdapat Tari Saman, tarian 'Seribu Tangan' yang diakui UNESCO. Di Sumatera Barat, budaya Minangkabau menonjol dengan sistem matrilineal, arsitektur Rumah Gadang yang ikonik, dan kuliner Rendang yang dinobatkan sebagai salah satu makanan terlezat di dunia. Pulau ini juga merupakan rumah bagi Danau Toba, danau vulkanik terbesar di dunia.",
	
	"Jawa": "Jawa adalah pusat peradaban kuno Indonesia dan pulau terpadat di dunia. Pulau ini adalah tempat lahirnya kerajaan-kerajaan Hindu-Buddha besar, yang meninggalkan warisan monumental seperti Candi Borobudur (candi Buddha terbesar di dunia) dan Candi Prambanan (kompleks candi Hindu termegah). Budaya Jawa sangat kaya akan filosofi dan seni, seperti Wayang Kulit, alunan musik Gamelan, dan seni membatik (Batik) yang diakui sebagai Warisan Budaya Takbenda oleh UNESCO.",
	
	"Kalimantan": "Kalimantan adalah pulau terbesar ketiga di dunia, yang wilayahnya terbagi antara Indonesia, Malaysia, dan Brunei. Bagian Indonesia dikenal sebagai 'paru-paru dunia' karena hutan hujannya yang luas, yang menjadi habitat bagi satwa langka seperti Orangutan. Pulau ini adalah rumah bagi ratusan sub-suku Dayak, yang terkenal dengan Rumah Betang (rumah panjang), seni tato trandisional, dan kepercayaan kuno Kaharingan.",
	
	"Sulawesi": "Pulau ini memiliki bentuk seperti huruf 'K' yang unik dan keanekaragaman budaya yang luar biasa. Di Tana Toraja, Suku Toraja mempraktikkan upacara pemakaman 'Rambu Solo' yang sangat megah dan kompleks, di mana arwah diantar dengan pengorbanan ternak. Mereka juga membuat 'Tau-tau', patung kayu seukuran manusia yang dipahat menyerupai orang yang telah meninggal. Selain itu, Suku Bugis di Sulawesi Selatan terkenal sebagai pelaut ulung dan pembuat Kapal Pinisi yang legendaris.",
	
	"Papua": "Papua adalah pulau paling timur Indonesia yang memiliki kekayaan alam dan budaya yang tak tertandingi. Pulau ini adalah rumah bagi lebih dari 250 bahasa suku yang berbeda. Suku Asmat di selatan terkenal di seluruh dunia karena seni ukir kayunya yang rumit dan spiritual. Di Lembah Baliem, Anda dapat bertemu Suku Dani yang masih mempertahankan tradisi kuno. Papua juga merupakan habitat asli Burung Cendrawasih yang dijuluki 'Burung Surga'.",
	
	"Bali": "Dikenal sebagai 'Pulau Dewata', Bali adalah destinasi dunia yang unik di mana budaya Hindu hidup berdampingan dengan modernitas. Agama Hindu Bali adalah perpaduan unik dari Hindu Siwa, Buddha, dan kepercayaan animisme lokal. Kehidupan sehari-hari dipenuhi dengan 'Canang Sari' (persembahan harian). Pulau ini terkenal dengan sistem irigasi sawah terasering 'Subak' yang diakui UNESCO, serta ribuan pura dan tarian sakral seperti Tari Kecak dan Legong.",
	
	"Nusa Tenggara": "Gugusan kepulauan ini terbentang di sebelah timur Bali. Nusa Tenggara Barat (NTB) meliputi Lombok, yang terkenal dengan Suku Sasak dan tradisi tenunnya. Nusa Tenggara Timur (NTT) adalah rumah bagi satwa purba, Komodo, di Taman Nasional Komodo. Di Pulau Flores, terdapat Danau Kelimutu, tiga danau kawah dengan warna yang bisa berubah-ubah. Di Sumba, tradisi 'Pasola' (perang berkuda) masih dilestarikan.",
	
	"Maluku": "Maluku dikenal dalam sejarah dunia sebagai 'Kepulauan Rempah-Rempah'. Selama berabad-abad, pulau-pulau ini adalah satu-satunya sumber cengkeh dan pala, yang memicu penjelajahan bangsa Eropa. Akibatnya, budaya Maluku sangat dipengaruhi oleh tradisi melaut yang kuat serta peninggalan benteng-benteng Portugis dan Belanda, terutama di Ambon dan Kepulauan Banda Neira.",
	
	"Banten": "Banten, di ujung barat Pulau Jawa, memiliki sejarah sebagai salah satu kesultanan Islam paling makmur dan berpengaruh di nusantara. Peninggalannya dapat dilihat di Masjid Agung Banten, yang memiliki menara unik mirip mercusuar, dan reruntuhan Keraton Surosoan. Banten juga merupakan rumah bagi Suku Baduy, masyarakat adat yang hidup terisolasi dan menolak teknologi modern untuk menjaga tradisi 'pikukuh' leluhur mereka.",
	
	"Yogyakarta": "Yogyakarta, atau 'Jogja', adalah Daerah Istimewa yang masih dipimpin oleh seorang Sultan dan dianggap sebagai jantung kebudayaan Jawa. Pusat kehidupannya adalah Keraton (Istana Sultan), yang masih menjadi tempat tinggal Sultan dan pusat tradisi. Di dekatnya terdapat Taman Sari atau 'Istana Air'. Sebagai kota pelajar, Jogja memiliki atmosfer yang dinamis, penuh dengan seni jalanan, galeri, musik, dan kuliner khas seperti Gudeg."
}

# --- Fungsi _ready() ---
func _ready():
	# 1. Hubungkan semua sinyal tombol
	btn_kembali.pressed.connect(_on_btn_kembali_pressed)
	btn_lanjut_kuis.pressed.connect(_on_btn_lanjut_kuis_pressed)
	
	# 2. Ambil nama daerah yang disimpan di skrip 'Global'
	var nama_daerah = Global.daerah_terpilih
	
	print("SCENE DESKRIPSI: Menerima data - '", nama_daerah, "'")
	
	# 3. Muat deskripsi yang sesuai
	if data_deskripsi.has(nama_daerah):
		label_judul.text = "Budaya " + nama_daerah
		label_deskripsi.text = data_deskripsi[nama_daerah]
	else:
		label_judul.text = "Error"
		label_deskripsi.text = "Data untuk daerah '" + nama_daerah + "' tidak ditemukan."

# --- Fungsi Tombol ---
func _on_btn_kembali_pressed():
	print("Tombol 'Kembali' ditekan. Kembali ke peta...")
	get_tree().change_scene_to_file("res://Scenes/pilihan_daerah.tscn")

func _on_btn_lanjut_kuis_pressed():
	print("Tombol 'Lanjut ke Kuis' ditekan untuk daerah: " + Global.daerah_terpilih)

	get_tree().change_scene_to_file("res://Scenes/control.tscn")
