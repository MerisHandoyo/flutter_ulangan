import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransaksiController extends GetxController {
  TextEditingController jumlahController = TextEditingController();

  RxInt jumlah = 0.obs;
  RxInt subtotal = 0.obs;
  RxDouble ppn = 0.0.obs;
  RxDouble totalBayar = 0.0.obs;

  void ubahJumlah(String value) {
    jumlah.value = int.tryParse(value) ?? 0;
  }

  void hitungTotal(int harga) {
    subtotal.value = harga * jumlah.value;
    ppn.value = subtotal.value * 5 / 100;
    totalBayar.value = subtotal.value + ppn.value;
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