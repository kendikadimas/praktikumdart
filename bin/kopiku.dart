import 'dart:async';
import 'dart:io';
import 'package:kopiku/customer.dart';

void main() async {
  print('=== Selamat datang di KopiKu ===');

  stdout.write('Masukkan nama pelanggan: ');
  String? name = stdin.readLineSync();

  if (name == null || name.isEmpty) {
    print('Nama tidak boleh kosong!');
    return;
  }

  var customer = Customer(name);
  customer.showInfo();

  bool running = true;
  double total = 0;

  while (running) {
    print('\n--- Menu Kopi ---');
    print('1. Kopi Hitam - Rp10000');
    print('2. Cappuccino - Rp15000');
    print('3. Es Kopi Susu - Rp20000');
    print('0. Selesai & Bayar');
    stdout.write('Pilih menu: ');

    var pilih = stdin.readLineSync();

    if (pilih == '0') {
      running = false;
    } else {
      try {
        total += hitungHarga(pilih!);
        customer.addPoints(5);
        print('Ditambahkan ke pesanan!');
      } catch (e) {
        print('Kesalahan input: $e');
      }
    }
  }

  print('\n=== Struk Pembelian ===');
  print('Total belanja: Rp$total');

  if (total >= 50000) {
    double diskon = total * 0.1;
    total -= diskon;
    print('Diskon 10%! Total setelah diskon: Rp$total');
  } else {
    print('Belum dapat diskon');
  }

  await prosesPembayaran();

  customer.showInfo();
  print('Pembayaran selesai. Terima kasih, ${customer.name}!');
}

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

Future<void> prosesPembayaran() async {
  print('\nMemproses pembayaran...');
  await Future.delayed(Duration(seconds: 2));
  print('Pembayaran berhasil!');
}
