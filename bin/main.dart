import 'dart:io';
import 'kalkulator.dart';

void main() {
  Kalkulator calc = Kalkulator();
  bool lanjut = true;

  print('=== KALKULATOR ===');

  while (lanjut) {
    try {
      double angka1 = mintaAngka('Masukkan angka pertama: ');
      double angka2 = mintaAngka('Masukkan angka kedua: ');

      int pilihan = pilihOperasi(calc);

      double hasil = calc.hitung(angka1, angka2, pilihan);

      print('\n=== HASIL ===');
      print('${calc.ambilNama(pilihan)}: $angka1 ${calc.ambilTanda(pilihan)} $angka2 = $hasil');

    } catch (e) {
      print('Terdapat masalah: $e');
    }

    lanjut = tanyaLanjut();

    if (lanjut) {
      print('\n' + '=' * 30);
    }
  }

  print('Terima kasih sudah pakai kalkulator!');
}

// Fungsi minta angka dari user
double mintaAngka(String pesan) {
  while (true) {
    try {
      stdout.write(pesan);
      String? input = stdin.readLineSync();

      if (input == null || input.trim().isEmpty) {
        print('Tidak boleh kosong! Silahkan Coba lagi.');
        continue;
      }

      double angka = double.parse(input.trim());
      return angka;

    } catch (e) {
      print('Harus angka! Contoh: 10 atau 5.5\n');
    }
  }
}

// Fungsi pilih operasi
int pilihOperasi(Kalkulator calc) {
  while (true) {
    print('\n=== PILIH OPERASI ===');
    print('[1] Tambah (+)');
    print('[2] Kurang (-)');
    print('[3] Kali (x)');
    print('[4] Bagi (÷)');

    try {
      stdout.write('Pilih (1-4): ');
      String? input = stdin.readLineSync();

      if (input == null || input.trim().isEmpty) {
        print('Tidak boleh kosong! Pilih 1-4.\n');
        continue;
      }

      int pilihan = int.parse(input.trim());

      if (calc.pilihanBenar(pilihan)) {
        return pilihan;
      } else {
        print('Salah! Pilih 1-4 saja.\n');
      }

    } catch (e) {
      print('Harus angka 1-4!\n');
    }
  }
}

// Fungsi tanya mau lanjut
bool tanyaLanjut() {
  while (true) {
    print('\nApakah mau hitung lagi?');
    stdout.write('Ketik Y atau T: ');
    String? input = stdin.readLineSync();

    if (input == null || input.trim().isEmpty) {
      print('Tidak boleh kosong! Ketik Y atau T.\n');
      continue;
    }

    String jawab = input.trim().toUpperCase();

    if (jawab == 'Y' || jawab == 'YA' || jawab == 'IYA') {
      return true;
    } else if (jawab == 'T' || jawab == 'TIDAK' || jawab == 'GA' || jawab == 'ENGGA') {
      return false;
    } else {
      print('Ketik Y untuk ya, T untuk tidak.\n');
    }
  }
}