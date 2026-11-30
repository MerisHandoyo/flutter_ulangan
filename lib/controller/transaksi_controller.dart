import 'package:flutter/material.dart';
import 'package:flutter_ulangan/models/makanan_model.dart';
import 'package:get/get.dart';

class TransaksiController extends GetxController {
  TextEditingController jumlahController = TextEditingController();

  RxInt jumlah = 0.obs;
  RxInt subtotal = 0.obs;
  RxDouble ppn = 0.0.obs;
  RxDouble totalBayar = 0.0.obs;

  RxList<MakananModel> keranjang = <MakananModel>[].obs;
  RxList<int> jumlahBarang = <int>[].obs;
  RxInt diskon = 0.obs;

  void ubahJumlah(String value) {
    jumlah.value = int.tryParse(value) ?? 0;
  }

  bool prosesTambahKeranjang(MakananModel makanan) {
    if (jumlah.value <= 0) {
      return false;
    }

    int jumlahDitambahkan = jumlah.value;

    for (int i = 0; i < jumlahDitambahkan; i++) {
      tambahKeranjang(makanan);
    }

    jumlahController.clear();
    jumlah.value = 0;

    return true;
  }

  void tambahKeranjang(MakananModel makanan) {
    int index = keranjang.indexWhere(
      (item) => item.namaMakanan == makanan.namaMakanan,
    );

    if (index != -1) {
      jumlahBarang[index]++;
    } else {
      keranjang.add(makanan);
      jumlahBarang.add(1);
    }

    hitungKeranjang();
  }

  void tambahJumlah(int index) {
    jumlahBarang[index]++;
    hitungKeranjang();
  }

  void kurangiJumlah(int index) {
    if (jumlahBarang[index] > 1) {
      jumlahBarang[index]--;
    } else {
      hapusBarang(index);
      return;
    }

    hitungKeranjang();
  }

  void hapusBarang(int index) {
    keranjang.removeAt(index);
    jumlahBarang.removeAt(index);

    hitungKeranjang();
  }

  int hitungTotalMakanan(int index) {
    int harga = keranjang[index].hargaMakanan;
    int jumlah = jumlahBarang[index];

    return harga * jumlah;
  }

  void hitungKeranjang() {
    subtotal.value = 0;

    for (int i = 0; i < keranjang.length; i++) {
      subtotal.value = subtotal.value + hitungTotalMakanan(i);
    }

    if (subtotal.value >= 50000) {
      diskon.value = (subtotal.value * 10 / 100).toInt();
    } else if (subtotal.value >= 25000) {
      diskon.value = (subtotal.value * 5 / 100).toInt();
    } else {
      diskon.value = 0;
    }

    int setelahDiskon = subtotal.value - diskon.value;

    ppn.value = setelahDiskon * 5 / 100;
    totalBayar.value = setelahDiskon + ppn.value;
  }

  void kosongkanKeranjang() {
    keranjang.clear();
    jumlahBarang.clear();

    subtotal.value = 0;
    diskon.value = 0;
    ppn.value = 0;
    totalBayar.value = 0;
  }

  String formatRupiah(num harga) {
    String angka = harga.toInt().toString();
    String hasil = "";

    for (int i = 0; i < angka.length; i++) {
      if (i > 0 && (angka.length - i) % 3 == 0) {
        hasil = hasil + ".";
      }

      hasil = hasil + angka[i];
    }

    return "Rp $hasil";
  }

  @override
  void onClose() {
    jumlahController.dispose();
    super.onClose();
  }
}
