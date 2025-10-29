Proyek KopiKu (Aplikasi Kasir CLI Dart)
Proyek ini adalah aplikasi Command-Line Interface (CLI) sederhana yang disimulasikan untuk sistem kasir kedai kopi "KopiKu". Aplikasi ini ditulis dalam bahasa Dart dan mendemonstrasikan konsep-konsep dasar pemrograman.

☕ Tentang Program
Aplikasi ini berfungsi sebagai mesin kasir sederhana. Program akan:

Menyapa pelanggan dan meminta input nama.

Membuat objek Customer untuk melacak pesanan dan poin.

Menampilkan menu kopi beserta harganya secara berulang dalam loop.

Mengizinkan pelanggan memilih item hingga mereka memilih "Selesai & Bayar".

Menghitung total belanja dan menambahkan poin untuk setiap item yang dibeli.

Mencetak struk, menerapkan diskon 10% jika total belanja di atas Rp50000.

Menyimulasikan proses pembayaran menggunakan async-await.

Menampilkan informasi akhir pelanggan (termasuk total poin) dan ucapan terima kasih.

⚙️ Alur Program
Logika utama program berada di bin/kopiku.dart.

Mulai: Program dimulai dengan fungsi main() dan mencetak sapaan.

Input Nama: Program meminta pengguna memasukkan nama pelanggan menggunakan stdin.readLineSync().

Validasi Nama: Program memeriksa apakah nama yang dimasukkan kosong. Jika ya, program berhenti.

Pembuatan Objek: Program membuat objek Customer baru dari kelas yang diimpor.

Loop Pemesanan: Program masuk ke while (running) loop untuk menampilkan menu.

Pengguna diminta memilih menu ('1', '2', '3', atau '0').

Jika '0': running diatur ke false dan loop berhenti.

Jika '1', '2', '3': Program masuk ke blok try.

Memanggil hitungHarga() untuk mendapatkan harga.

Harga ditambahkan ke total dan poin pelanggan ditambah.

Jika input salah: hitungHarga() akan melempar Exception, yang akan ditangkap (catch (e)).

Cetak Struk: Program mencetak "=== Struk Pembelian ===".

Logika Diskon: Program menggunakan if (total >= 50000) untuk memeriksa diskon 10%.

Proses Pembayaran: Program memanggil await prosesPembayaran().

Selesai: Program menampilkan informasi akhir pelanggan.

🔬 Analisis Aspek Pemrograman
Berikut adalah pembedahan konsep-konsep pemrograman yang digunakan dalam proyek ini.

1. Operasi Aritmatika
Operasi aritmatika dasar digunakan untuk kalkulasi harga, diskon, dan poin.

Perkalian (*): Digunakan untuk menghitung diskon.

Dart

// bin/kopiku.dart
double diskon = total * 0.1;
Penjumlahan (+ / +=): Digunakan untuk mengakumulasi total belanja dan menambah poin pelanggan.

Dart

// bin/kopiku.dart
total += hitungHarga(pilih!);

// lib/customer.dart
void addPoints(int p) {
  points += p;
}
Pengurangan (- / -=): Digunakan untuk mengurangi total harga dengan diskon.

Dart

// bin/kopiku.dart
total -= diskon;
2. If Else, For, While
Struktur kontrol ini mengatur alur program.

If / Else: Digunakan untuk validasi input nama dan menentukan apakah pelanggan mendapat diskon.

Dart

// bin/kopiku.dart (Logika Diskon)
if (total >= 50000) {
  double diskon = total * 0.1;
  total -= diskon;
  print('Diskon 10%! Total setelah diskon: Rp$total');
} else {
  print('Belum dapat diskon');
}
While: Digunakan sebagai loop utama program untuk terus menampilkan menu pemesanan.

Dart

// bin/kopiku.dart
bool running = true;
while (running) {
  // ... tampilkan menu ...
  if (pilih == '0') {
    running = false; // Menghentikan loop
  } else {
    // ... proses pesanan ...
  }
}
For: Loop for tidak digunakan dalam logika inti aplikasi KopiKu ini.

3. Fungsi
Program ini memecah logikanya menjadi beberapa fungsi.

main: Titik masuk utama program (void main() async).

Fungsi dengan switch: hitungHarga() adalah fungsi yang menerima String dan mengembalikan double. Fungsi ini menggunakan switch untuk menentukan harga berdasarkan kode menu.

Dart

// bin/kopiku.dart
double hitungHarga(String kode) {
  switch (kode) {
    case '1':
      return 10000;
    case '2':
      return 15000;
    case '3':
      return 20000;
    default:
      throw Exception('Menu tidak tersedia');
  }
}
4. Import
Kata kunci import digunakan untuk mengakses kode dari file atau pustaka lain.

Dart

// bin/kopiku.dart

// Mengimpor pustaka inti Dart untuk Asinkron (Future, Duration)
import 'dart:async';

// Mengimpor pustaka inti Dart untuk Input/Output (stdout, stdin)
import 'dart:io';

// Mengimpor file lokal (Class Customer) dari direktori lib
import 'package:kopiku/customer.dart';
5. Exception (Penanganan Kesalahan)
Program ini menggunakan try-catch untuk menangani input menu yang tidak valid.

throw: Di dalam hitungHarga(), jika kode menu tidak dikenal, program "melempar" sebuah Exception.

try-catch: Di dalam loop while di main, pemanggilan hitungHarga() dibungkus dengan blok try. Jika Exception terjadi, blok catch akan menangkapnya dan mencetak pesan kesalahan.

Dart

// bin/kopiku.dart
try {
  total += hitungHarga(pilih!);
  customer.addPoints(5);
  print('Ditambahkan ke pesanan!');
} catch (e) {
  // 'e' adalah objek Exception yang dilempar
  print('Kesalahan input: $e');
}
6. Async Await
Konsep asynchronous programming digunakan untuk menyimulasikan proses pembayaran yang butuh waktu.

async: Kata kunci async ditambahkan ke fungsi main dan prosesPembayaran.

Future: Fungsi prosesPembayaran mengembalikan Future<void>, menandakan operasi yang akan selesai di masa depan.

await: Digunakan untuk menjeda eksekusi dan menunggu Future selesai.

await Future.delayed(...) digunakan untuk menyimulasikan jeda 2 detik.

await prosesPembayaran() digunakan di main untuk menunggu simulasi pembayaran selesai.

Dart

// bin/kopiku.dart
Future<void> prosesPembayaran() async {
  print('\nMemproses pembayaran...');
  // Menunggu 2 detik
  await Future.delayed(Duration(seconds: 2));
  print('Pembayaran berhasil!');
}
7. Class dan Object
Program ini menggunakan Object-Oriented Programming (OOP) dasar.

Class (lib/customer.dart): Ini adalah blueprint Customer. Ia mendefinisikan properti (name, points) dan metode (addPoints(), showInfo()).

Dart

// lib/customer.dart
class Customer {
  String name;
  int points = 0; // Properti

  Customer(this.name); // Constructor

  // Metode
  void addPoints(int p) {
    points += p;
  }

  void showInfo() {
    print('Pelanggan: $name | Poin: $points');
  }
}
Object (bin/kopiku.dart): Ini adalah instance atau wujud nyata dari Class. var customer = Customer(name); membuat objek Customer baru di memori.

Dart

// bin/kopiku.dart

// Membuat Objek (Instance) dari Class Customer
var customer = Customer(name);

// Menggunakan Metode dari Objek
customer.addPoints(5);
customer.showInfo();
