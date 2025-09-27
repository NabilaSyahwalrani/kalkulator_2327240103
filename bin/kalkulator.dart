class Kalkulator {
  double tambah(double a, double b) {
    return a + b;
  }
  double kurang(double a, double b) {
    return a - b;
  }
  double kali(double a, double b) {
    return a * b;
  }
  double bagi(double a, double b) {
    if (b == 0) {
      throw ArgumentError('Tidak bisa bagi dengan nol!');
    }
    return a / b;
  }
  double hitung(double angka1, double angka2, int pilihan) {
    if (pilihan == 1) {
      return tambah(angka1, angka2);
    } else if (pilihan == 2) {
      return kurang(angka1, angka2);
    } else if (pilihan == 3) {
      return kali(angka1, angka2);
    } else if (pilihan == 4) {
      return bagi(angka1, angka2);
    } else {
      throw ArgumentError('Pilihan salah!');
    }
  }
  String ambilNama(int pilihan) {
    if (pilihan == 1) {
      return 'Tambah';
    } else if (pilihan == 2) {
      return 'Kurang';
    } else if (pilihan == 3) {
      return 'Kali';
    } else if (pilihan == 4) {
      return 'Bagi';
    } else {
      return 'Salah';
    }
  }
  String ambilTanda(int pilihan) {
    if (pilihan == 1) {
      return '+';
    } else if (pilihan == 2) {
      return '-';
    } else if (pilihan == 3) {
      return 'x';
    } else if (pilihan == 4) {
      return '÷';
    } else {
      return '?';
    }
  }
  bool pilihanBenar(int pilihan) {
    if (pilihan == 1 || pilihan == 2 || pilihan == 3 || pilihan == 4) {
      return true;
    } else {
      return false;
    }
  }
}