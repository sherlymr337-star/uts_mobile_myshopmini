-	 Tentang Aplikasi
Toko Fashion adalah aplikasi mobile yang menampilkan katalog produk fashion dengan 3 kategori utama:
•	👕 Atasan - Blouse, kemeja, tunik, kaos
•	👖 Bawahan - Celana jeans, rok, kulot
•	🧕 Jilbab - Pashmina, segi empat, bergo, khimar
Aplikasi ini dibuat untuk tugas mata kuliah Pemrograman Mobile menggunakan framework Flutter.

-	 Fitur
•	✅ Tampilan daftar kategori produk
•	✅ Grid view produk per kategori (2 kolom)
•	✅ Detail produk dengan harga
•	✅ Navigasi antar halaman yang smooth
•	✅ UI sederhana dan mudah digunakan
•	✅ Responsive design

-	 Screenshots
Home Screen
<img src="screenshots/home.png" width="250"> 
Halaman utama dengan 3 kategori
Product List
<img src="screenshots/product_list.png" width="250"> 
Daftar produk dalam grid 2 kolom
Product Detail
<img src="screenshots/detail.png" width="250"> 
Detail produk dengan harga
-	Teknologi
Teknologi	Versi	Deskripsi
Flutter	3.35.7	Framework UI
Dart	-	Bahasa pemrograman
Android SDK	API 33	Target Android

-	Struktur Project
myshop_mini/
├── lib/
│   └── main.dart              # File utama aplikasi
├── android/                   # Konfigurasi Android
├── ios/                       # Konfigurasi iOS
├── test/                      # Unit tests
├── pubspec.yaml              # Dependencies
└── README.md                 # Dokumentasi
________________________________________
-	Cara Menjalankan
Prerequisites
Pastikan sudah terinstall:
•	Flutter SDK (versi 3.x atau lebih baru)
•	Android Studio atau VS Code
•	Android SDK & Emulator
Langkah-langkah
1.	Clone repository
2.	git clone https://github.com/username/myshop_mini.git
3.	cd myshop_mini
4.	Install dependencies
5.	flutter pub get
6.	Jalankan aplikasi
7.	flutter run
8.	Build APK (opsional)
9.	flutter build apk --release
________________________________________
-	Widget yang Digunakan
Layout Widgets
•	Scaffold - Struktur dasar halaman
•	AppBar - Header aplikasi
•	Column & Row - Layout vertikal & horizontal
•	Container - Wrapper styling
•	Padding - Spacing
•	SizedBox - Jarak antar widget
List & Grid Widgets
•	ListView.builder - List kategori scrollable
•	GridView.builder - Grid produk 2 kolom
•	SliverGridDelegateWithFixedCrossAxisCount - Grid layout
Interaksi Widgets
•	GestureDetector - Deteksi tap
•	ElevatedButton - Tombol
•	Navigator.push - Navigasi ke halaman baru
•	Navigator.pop - Kembali ke halaman sebelumnya
Styling Widgets
•	BoxDecoration - Border, radius, shadow
•	BorderRadius - Sudut melengkung
•	Border - Garis tepi
•	Icon - Icon material
-	Data Aplikasi
Kategori
Kategori	Jumlah Produk	Icon
Atasan	4	checkroom
Bawahan	4	shopping_bag
Jilbab	4	umbrella
Produk
-	 Alur Aplikasi
HomeScreen (Kategori)
    ↓
[User tap kategori]
    ↓
ProductListScreen (Daftar Produk)
    ↓
[User tap produk]
    ↓
ProductDetailScreen (Detail Produk)
    ↓
[Tombol Kembali]
    ↓
Kembali ke ProductListScreen


-	 Lisensi
Project ini dibuat untuk keperluan edukasi/tugas kuliah.

