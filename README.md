![CI](https://github.com/parsyarifqi/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)

### Tugas 7 ###

### Pertanyaan Reflektif
1. Widget tree adalah struktur tree yang terbentuk dari semua widget di aplikasi flutter. Aplikasi flutter hampir semua terdiri dari widget-widget yang membentuk hubungan parent-child dimana widget parent membungkus widget child. Widget parent menetapkan batasan/aturan dan properti yang membungkus widget child dan widget child mematuhi batasan/aturan serta mewarisi properti yang ditetapkan widget parent dengan batasan/aturannya sendiri.

2. -MyApp : root widget aplikasi
-MaterialApp : menyediakan tema, judul, dan home   
-MyHomePage : Halaman utama yang bersifat stateless
-Scaffold : menyediakan struktur visual dasar halaman
-AppBar : menampilkan bar bagian atas halamn aplikasi
-Padding : Body halaman utama dengan padding di sekelilingnya
-SingleChildScrollView : membuat konten-konten bisa di scroll (scrollable)
-Column : Menyusun elemen-elemen seperti infocard dan tombol menu portofolio dalam bentuk kolom 
-Row : Menampilkan 3 infocard yang berisi informasi NPM, Nama, dan kelas dalam bentuk baris
-Center : memuat pesan sambutan dan kisi tombol menu portofolio pada bagian tengah.
-SizedBox : memberikan jarak antar elemen dengan ukuran yang ditentukan
-Container : menyesuaikan ukuran kartu
-Text : menampilkan teks
-Icon : Menampilkan ikon
-Card : kartu bergaya material
-Material : Membuat permukaan material berwarna dan bersudut membulat.
-InkWell : mendeteksi sentuhan dan memberikan efek ripple
-SnackBar : menampilkan pesan singkat dibawah layar ketika menekan tombol
-InfoCard :  kartu yang berisi informasi nama,npm, dan kelas
-ItemCard : kartu yang berisi tombol menu portofolio

3. MaterialApp adalah widget yang digunakan sebagai root/akar yang membungkus seluruh widget pada aplikasi flutter. MaterialApp digunakan sebagai akar/root karena MaterialApp menyediakan aturan gaya Material Design. Tanpa MaterialApp, widget dasar seperti teks atau tombol tidak akan memiliki atuaran gaya MaterialDesign yang benar.

4. Stateless widget adalah widget yang bersifat immutable yang artinya tampilan widget bersifat tetap selama data yang diterima tidak berbuah. Pada contoh myportofolio, tampilan InfoCard bersifat tetap selama kita tidak merubah data Nama, NPM, dan kelas saat aplikasi berjalan. Stateful widget adalah widget yang dapat berubah. perubahan data disimpan sebagai objek state. Pada saat aplikasi berjalan, tampilan widget dapat berubah berdasarkan data dari konstruktor dan variabel state. State diperbarui melalui fungsi setState() agar flutter menjalankan build() lagi. Stateless widget baiknya digunakan saat ingin menampilkan data yang bersifat statis seperti data Nama,NPM, dan kelas yang bersifat tetap dan tidak berubah-ubah sedangkan stateful widget baiknya digunakan sat ingin menampilkan data dinamis yang berubah-ubah state seperti informasi jumlah pengunjung, counter jumlah star, dan lain sebagainya.

5. BuildContext adalah object yang menunjukkan posisi widget dalan widget tree. Melalui BuildContext, widget dapat mengakses informasi/konteks dari widget parentnya. Dalam method build, BuildContext digunakan sebagai argumen dalam method Build. Gunanya sebagai penunjuk agar konteks seperti properti atau data dari widget parent dapat diakses dan digunakan dalam method build sendiri.

6. Hot reload dalam flutter adalah fitur dalam flutter yang memuat perubahan pada kode aplikasi langsung kedalam aplikasi yang sedang berjalan sehingga kita dapat langsung melihat hasil perubahan pada kode tanpa harus mereset state aplikasi yang sedang berjalan. perbedaannya dengan hot refresh adalah hot refresh mengkompilasi lalu menjalankan ulang kode sehingga mereset state aplikasi yang sedang berjalan. 


### AI Disclosure
Dengan ini saya menyatakan bahwa pengerjaan Tugas Individu 7 ini saya kerjakan dengan menggunakan bantuan AI. Strategi penggunaan AI saya adalah dengan meminta AI untuk membagi tahapan pengerjaan tugas menjadi beberapa step yang terstruktur agar progress pengerjaan tugas dapat di track dengan jelas. Saya meminta AI untuk mebuat saya turut ikut mengerjakan dan tidak hanya copy paste tanpa pikir panjang. Pada setiap langkahnya AI memberikan saya pertanyaan terkait pemahaman saya terhadap kode agar saya lebih dapat memahami alur kode yang saya buat. Selain itu saya juga menggunakan AI untuk melakukan debugging dan mendeteksi bug/kesalahan dalam kode saya.
link percakapan AI yang saya gunakan dalam pengerjaan tugas individu 7: https://claude.ai/share/eab35d1e-ff47-4749-9e6f-da05601983d7

### Instruksi Setup Mingguan
-Membuat branch baru sesuai dengan tugas/tutorial yang diberikan
-Menegerjakan tugas/tutorial secara bertahap dalam langkah-langkah yang terstruktur
-Melakukan commit setiap langkah atau setiap perbaikan bug/kesalahan yang dilakukan
-Melakukan merge ke branch main agar tetap sinkron

### Progress Mingguan
15 November: Menambahkan atribut warna ke class ItemHomepage dan menambahkan argumen warna ke list Items.
15 November: menggunakan warna background dari atribut warna item pada ItemCard instead of warna sekunder dari sekma tema aplikasi
15 November: Menambahkan beberapa action card menu portofolio serta mengatasi masalah overflow konten dengan membuat homepage scrollable
15 November: Memperbaiki typo tulisan myportofolio pada header
15 November: Menempatkan tombol logout pada urutan terakhir.
16 November: Menjawab pertanyaan reflektif, membuat AI Disclosure, Membuat instruksi setup mingguan, serta menambahkan progress mingguan.
16 November: Mengedit jawaban pertanyaan reflektif nomor 4.


### Tugas 8 ###

### Pertanyaan Reflektif 
1. Navigator.push(): Menambahkan halaman baru kedalam stack, halaman yang sedang aktif akan ditimpa dengan halaman baru. Ketika pengguna menekan tombol back, tampilan akan kembali ke halaman sebelumnya yang ditimpa


Navigator.pushReplacement(): Menggantikan sepenuhnya halaman di stack paling atas dengan halaman baru. Ketika pengguna menekean tombol back, tampilan akan kembali ke halaman sebelum halaman yang digantikan.


Navigator.pop(): Menutup halaman saat ini dan kembali ke halaman sebelumnya di navigation stack.


Metode yang digunakan untuk membuka formulir dari kartu aksi adalah Navigator.push().


Opsi home di drawer menggunakan Navigator.pushReplacement(context, MaterialPageRoute(build (context) => MyHomePage(),),) ketika opsi home dipilih maka halaman pada stack yang saat ini sedang dibuka (misalkan tampilan formulir tambah proyek) akan digantikan dengan tampilan Home dengan memanggil route MyHomePage() dan tampilan akan berpindah ke home page.


2. Scaffold berfungsi sebagai kerangka utama yang mengatur struktur seperti AppBar dan Drawer. AppBar berfungsi menampilkan bagian atas halaman seperti judul dan tombol navigasi. AppBar memastikan tampilan header yang konsisten antar halaman. Drawer menyediakan menu navigasi untuk berpindah antar halaman. Gabungan dari ketiga elemen tersebut menjaga konsistensi struktur dan navigasi antar halaman berbeda.

### AI Disclosure
Dengan ini saya menyatakan bahwa pengerjaan Tugas Individu 8 ini saya kerjakan dengan menggunakan bantuan AI. Strategi penggunaan AI saya adalah dengan meminta AI untuk membagi tahapan pengerjaan tugas menjadi beberapa step yang terstruktur agar progress pengerjaan tugas dapat di track dengan jelas. Saya meminta AI untuk mebuat saya turut ikut mengerjakan dan tidak hanya copy paste tanpa pikir panjang. Pada setiap langkahnya AI memberikan saya pertanyaan terkait pemahaman saya terhadap kode agar saya lebih dapat memahami alur kode yang saya buat. Selain itu saya juga menggunakan AI untuk melakukan debugging dan mendeteksi bug/kesalahan dalam kode saya.
link percakapan AI yang saya gunakan dalam pengerjaan tugas individu 8:

### Instruksi Setup Mingguan:
-Membuat branch baru sesuai dengan tugas/tutorial yang diberikan
-Menegerjakan tugas/tutorial secara bertahap dalam langkah-langkah yang terstruktur
-Melakukan commit setiap langkah atau setiap perbaikan bug/kesalahan yang dilakukan
-Melakukan merge ke branch main agar tetap sinkron

### Progress Mingguan

### Tugas 9 ###

### Pertanyaan Reflektif 

1. @JsonSerializable(fileRename: FieldRename.snake) digunakan untuk menentukan format JSON yang dikirim ke django. sehingga widget hanya mengisi field seperti startedAt dan endedAt lalu toJson() menghasilkan key started_at dan ended_at.

@JsonKey(includeToJson: false) membuat id tetap bisa id tetap bisa dibaca dari respons API, tetapi id tidak ikut disertakan saat model dikirim sebagai JSON.

Contoh bug yang dicegah adalah ketika widget membuat Map<String, dynamic> sendiri dan menulis key startedAt, Django tidak menerima field wajib started_at dan bisa menolak submit dengan http 400. dengan Experience.toJson(), nama key berasal dari serialisasi model sehingga widget tidak perlu mengetik ulang.

2. initState() menyimpan satu Future untuk setiap fetch data. build(() bisa dipanggil berulang kali selama screen yang sama masih terbuka. Jika getExperience9) dipoanggil langsung di build(), setiap rebuild bisa membuat request baru dan membuat indikator loading muncul lagi. Di ExperienceListSCreen, request pertama dibuat di initState(). saat pengguna menekan Retry atau refresh, _reload() akan sengaja mengganti Future agar daftar bisa dimuat ulang.

ApiException menjaga informasi tentang kegagalan HTTP. Dengan melempar exception yang memuat status code dan pesan server, FutureBuilder bisa memakai snapshot.hasError untuk menampilkan pesan dan tombol Retry. Sebaliknya, jika API mengembalikan null, aplikasi dapat menampilkan pesan No Experiences found padahal server mengembalikan 404. List Kosong berarti request berhasil dan belum ada experience. Status code juga memungkinkan penanganan khsuus seperti menghapus sesi dan meminta login ulang saat menerima 401.

3. TokenAuthentication membaca token dari header Authorization: <token> untuk mengotorisasi pengguna sedangkan SessionAuthentication membaca session cookie lalu mengenali sesion pengguna yang dibuat saat login.

myportofolio_mobile menggunakan TokenAuthentication karena flutter mengakses django sebagai API. Saat login, flutter meminta token ke POST /api/v1/auth/token/, lalu menyimpan token di AuthState kemudian mengirimkan token tersebut pada request yang membutuhkan autentikasi. SessionAuthentication tetap dipakai untuk pengguna web yang sudah login ke Django. Browser mengirim cookie sessionid, lalu Django memakai sesi tersebut untuk mengenali pengguna. Untuk request yang mengubah data, seperti POST, autentikasi berbasis sesi juga memerlukan token CSRF. Pengguna web bisa memakai sesi yang sudah ada saat mengakses API yang mendukungnya.

4. Job build (very_good_workflows) berfungsi menjalankan setup (build_runner untuk membuat berkas generated), lalu menjalankan pengecekan kualitas kode (dart format, flutter analyze, dan flutter test) sebagai syarat lolos sebelum build APK. Sementara Job build_apk berjalan setelah build sukses (needs: build), mengambil dependensi, menjalankan build_runner, membangun APK rilis (flutter build apk --release), lalu mengunggah app-release.apk sebagai artifact GitHub Actions.

*.g.dart terletak di .gitignore meski CI membutuhkannya karena *.g.dart adalah kode hasil generasi otomatis, jadi menyimpannya di Git hanya menambah diff panjang dan memicu merge conflict saat model berubah. CI maupun developer bisa membuatnya ulang kapan saja lewat build_runner dari kode sumber model.

### AI Disclosure
Dengan ini saya menyatakan bahwa pengerjaan Tugas Individu 9 ini saya kerjakan dengan menggunakan bantuan AI. Strategi penggunaan AI saya adalah dengan meminta AI untuk membagi tahapan pengerjaan tugas menjadi beberapa step yang terstruktur agar progress pengerjaan tugas dapat di track dengan jelas. Saya meminta AI untuk mebuat saya turut ikut mengerjakan dan tidak hanya copy paste tanpa pikir panjang. Pada setiap langkahnya AI memberikan saya pertanyaan terkait pemahaman saya terhadap kode agar saya lebih dapat memahami alur kode yang saya buat. Selain itu saya juga menggunakan AI untuk melakukan debugging dan mendeteksi bug/kesalahan dalam kode saya.
link percakapan AI yang saya gunakan dalam pengerjaan tugas individu 9: https://claude.ai/share/e6dde7f8-28d8-4923-aae4-f4dd00f7e9bf

### Instruksi Setup Mingguan
-Membuat branch baru sesuai dengan tugas/tutorial yang diberikan
-Menegerjakan tugas/tutorial secara bertahap dalam langkah-langkah yang terstruktur
-Melakukan commit setiap langkah atau setiap perbaikan bug/kesalahan yang dilakukan
-Melakukan merge ke branch main agar tetap sinkron
-Menjalankan dart run build_runner build --delete-conflicting-outputs
-Menjalankan flutter run --dart-define=API_BASE_URL=http://localhost:8000

### Progress Mingguan
29 November: membuat model experience.dart
29 November: menambahkan fungsi getExperiences() dan createExperience() di api_client.dart
29 November: menambahkan file experience_detail_screen.dart dan experience_list_screen.dart serta memperbaiki url logout
29 November: link experience list dari drawer dan home card.
29 November: memastikan user sudah login sebelum mengakses add experience
29 November: menambahkan field thumbnail di experience_form.dart
29 November: menambahkan authenticated experience pada form submission
29 November: menghandle status 401 dengan clear session
29 November: menghapus widget boilerplate test
29 November: unblock experience submission setelah relogin
29 November: menjawab pertanyaan reflektif, menambahkan AI Disclosure, instruksi mingguan, dan progress Mingguan.

### Link backend django
https://github.com/parsyarifqi/myportofolio