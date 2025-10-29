# Program KopiKu (Aplikasi Kasir CLI Dart)

Program ini adalah aplikasi **Command-Line Interface (CLI)** sederhana yang disimulasikan untuk sistem kasir kedai kopi **"KopiKu"**.  
Aplikasi ini ditulis dalam bahasa **Dart** dan mendemonstrasikan konsep-konsep dasar pemrograman.

---

## Tentang Program

Aplikasi ini berfungsi sebagai mesin kasir sederhana. Program akan:

- Menyapa pelanggan dan meminta input nama.  
- Membuat objek `Customer` untuk melacak pesanan dan poin.  
- Menampilkan menu kopi beserta harganya secara berulang dalam loop.  
- Mengizinkan pelanggan memilih item hingga memilih **"Selesai & Bayar"**.  
- Menghitung total belanja dan menambahkan poin untuk setiap item yang dibeli.  
- Mencetak struk, menerapkan **diskon 10%** jika total belanja di atas Rp50.000.  
- Menyimulasikan proses pembayaran menggunakan **async-await**.  
- Menampilkan informasi akhir pelanggan (termasuk total poin) dan ucapan terima kasih.

---

## Alur Program

Logika utama program berada di `bin/kopiku.dart`.

1. **Mulai** → Program dimulai dengan fungsi `main()` dan mencetak sapaan.  
2. **Input Nama** → Pengguna diminta memasukkan nama menggunakan `stdin.readLineSync()`.  
3. **Validasi Nama** → Jika nama kosong, program berhenti.  
4. **Pembuatan Objek** → Program membuat objek `Customer` baru dari class yang diimpor.  
5. **Loop Pemesanan**  
   - Menampilkan menu dan meminta input pilihan (`'1'`, `'2'`, `'3'`, atau `'0'`).  
   - Jika `'0'` → keluar dari loop.  
   - Jika `'1'`, `'2'`, `'3'` → program menghitung harga dan menambah poin.  
   - Jika input salah → ditangani dengan `try-catch`.  
6. **Cetak Struk** → Program mencetak `"=== Struk Pembelian ==="`.  
7. **Logika Diskon** → Diskon 10% jika total ≥ Rp50.000.  
8. **Proses Pembayaran** → Menjalankan `await prosesPembayaran()`.  
9. **Selesai** → Menampilkan informasi pelanggan dan ucapan terima kasih.

---

## Analisis Aspek Pemrograman

### 1. Operasi Aritmatika
Digunakan untuk menghitung harga, diskon, dan poin pelanggan.

**Perkalian (`*`) — Menghitung diskon**

// bin/kopiku.dart
double diskon = total * 0.1;

**Penjumlahan (+, +=) — Mengakumulasi total dan poin**

// bin/kopiku.dart
total += hitungHarga(pilih!);

// lib/customer.dart
void addPoints(int p) {
  points += p;
}

**Pengurangan (-, -=) — Mengurangi total dengan diskon**

// bin/kopiku.dart
total -= diskon;

### 2. If Else, For, While

Struktur kontrol utama yang mengatur alur logika program.

**If / Else (Logika Diskon)**
// bin/kopiku.dart
if (total >= 50000) {
  double diskon = total * 0.1;
  total -= diskon;
  print('Diskon 10%! Total setelah diskon: Rp$total');
} else {
  print('Belum dapat diskon');
}

**While (Loop Menu Pemesanan)**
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

### 3. Fungsi

Program memecah logika menjadi beberapa fungsi.

**Fungsi main() (entry point)**

void main() async {
  // titik masuk program
}

**Fungsi dengan switch (hitungHarga)**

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

**import**
// bin/kopiku.dart

import 'dart:async'; // Untuk Future dan Duration
import 'dart:io';    // Untuk stdin dan stdout
import 'package:kopiku/customer.dart'; // File lokal (Class Customer)

### 5. Exception (Penanganan Kesalahan)
Menangani input menu yang tidak valid dengan try-catch.
// bin/kopiku.dart
try {
  total += hitungHarga(pilih!);
  customer.addPoints(5);
  print('Ditambahkan ke pesanan!');
} catch (e) {
  print('Kesalahan input: $e');
}

### 6. Async & Await
Digunakan untuk mensimulasikan proses pembayaran.

// bin/kopiku.dart
Future<void> prosesPembayaran() async {
  print('\nMemproses pembayaran...');
  await Future.delayed(Duration(seconds: 2)); // Simulasi delay 2 detik
  print('Pembayaran berhasil!');
}

### 7. Class & Object 
Program menggunakan konsep Object-Oriented Programming (OOP).
Class: Customer

// lib/customer.dart
class Customer {
  String name;
  int points = 0;

  Customer(this.name);

  void addPoints(int p) {
    points += p;
  }

  void showInfo() {
    print('Pelanggan: $name | Poin: $points');
  }
}

Object: Membuat dan menggunakan instance

// bin/kopiku.dart
var customer = Customer(name);

customer.addPoints(5);
customer.showInfo();

