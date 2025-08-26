import 'dart:io';

class Book {
  String name;
  int kodeBuku;
  String creator;
  int release;
  String status;

  Book(this.name, this.kodeBuku, this.creator, this.release, this.status);
}

void startOption() {
  print("1. tambahkan buku");
  print("2. list");
  print("3. pinjam buku");
  print("4. kembalikan buku");
  print("5. hapus buku");
  print("6. exit");
}

List<Book> data = [];

void main() {
  while (true) {
    startOption();
    stdout.write("apa yang kamu mau? ");
    String optionStart = stdin.readLineSync()!;

    switch (optionStart) {
      case "1":
        addBook();
        break;
      case "2":
        list();
        break;
      case "3":
        rentBook();
        break;
      case "4":
        returnBook();
        break;
      case "5":
        deleteBook();
        break;
      case "6":
        print("terima kasih sudah berkunjung");
        exit(0);
    }
  }
}

void addBook() {
  stdout.write("masukan judul buku: ");
  String name = stdin.readLineSync()!;

  stdout.write("masukan kode buku: ");
  int kodeBuku = int.parse(stdin.readLineSync()!);

  stdout.write("masukan nama penulis buku: ");
  String creator = stdin.readLineSync()!;

  stdout.write("masukan tahun terbit buku: ");
  int release = int.parse(stdin.readLineSync()!);

  String status = "tersedia";

  data.add(Book(name, kodeBuku, creator, release, status));
}

void list() {
  print("daftar buku yang tersedia! ");
  if (data.isEmpty) {
    print("belum ada buku yang ditambahkan kedalam list");
  } else {
    for (var i in data) {
      print(
        "judul buku: ${i.name},kode buku: ${i.kodeBuku}, nama penulis: ${i.creator}, tahun terbit: ${i.release}, status: ${i.status}. ",
      );
    }
  }
}

void rentBook() {
  print("kondirmasi peminjaman dengan masukan 1");
  print("1. masukan kode disini");
  print("2. kembali");

  stdout.write("masukan opsi (1/2): ");
  String optionRentBook = stdin.readLineSync()!;

  if (optionRentBook == "1") {
    stdout.write("masukan kode bukunya!");
    int? kodeBukuDipinjam = int.tryParse(stdin.readLineSync()!);

    bool foundBook = false;
    for (var item in data) {
      if (kodeBukuDipinjam == item.kodeBuku) {
        print("buku berhasil ditemukan dengan judul ${item.name}. ");
        stdout.write("konfirmasi peminjaman buku ini!:  (y/n)");
        String konfirmasiPinjaman = stdin.readLineSync()!;

        if (konfirmasiPinjaman == "y") {
          stdout.write("masukan namamu: ");
          String namaPeminjam = stdin.readLineSync()!;
          item.status = "dipinjam oleh $namaPeminjam";
          print(
            "buku ${item.name} sekarang berstatus dipinjam oleh $namaPeminjam ",
          );
        } else if (konfirmasiPinjaman == "n") {
          return;
        }
        foundBook = true;
        break;
      }
    }
    if (!foundBook) {
      print("buku yang kamu cari tidak ada!");
    }
  } else if (optionRentBook == "2") {
    return;
  }
}

void returnBook() {
  stdout.write("masukan kode buku yang kamu pinjam! ");
  int? kodePengembalianBuku = int.tryParse(stdin.readLineSync()!);

  if (kodePengembalianBuku == null) {
    print("kode tidak valid");
    return;
  }

  bool rfound = false;
  for (var i in data) {
    if (kodePengembalianBuku == i.kodeBuku) {
      rfound = true;
      if (i.status == "tersedia") {
        print("buku '${i.name}' masih tersedia, gak bisa dikembalikan!");
        return;
      } else {
        print("buku berhasil ditemukan dengan judul ${i.name}");
        stdout.write("konfirmasi pengembalian? (y/n) ");
        String konfirmasiPengembalian = stdin.readLineSync()!;

        if (konfirmasiPengembalian.toLowerCase() == "y") {
          i.status = "tersedia";
          print("buku yang dipinjam telah tersedia kembali");
        } else {
          print("pengembalian dibatalkan!");
        }
        break;
      }
    }
  }
  if (!rfound) {
    print("buku yang kamu cari tidak ada!");
  }
}

void deleteBook() {
  print("masukan kode buku yang mau dihapus!: ");
  stdout.write("tulis disini!: ");
  int? codeforDeleteBook = int.tryParse(stdin.readLineSync()!);

  if (codeforDeleteBook == null) {
    print("masukan kode buku yang tersedia di list: ");
  }

  bool found = false;
  for (var i in data) {
    if (codeforDeleteBook == i.kodeBuku) {
      print("buku berhasil  ditemukan dengan judul ${i.name}.");
      stdout.write("apakah kamu mau menghapus buku ini? ");
      String confirmDelete = stdin.readLineSync()!;

      if (confirmDelete == "yes") {
        data.remove(i);
      } else {
        print("penghapusan dibatalkan");
      }
      found = true;
      break;
    }
  }
  if (!found) {
    print("buku yang kamu cari tidak ada!");
  }
}
