import 'package:flutter/material.dart';
import 'package:flutter_ulangan/controller/transaksi_controller.dart';
import 'package:flutter_ulangan/models/makanan_model.dart';
import 'package:get/get.dart';

class TransaksiPage extends StatelessWidget {
  TransaksiPage({super.key});

  final controller = Get.put(TransaksiController());

  @override
  Widget build(BuildContext context) {
    final MakananModel makanan = Get.arguments;

    return Scaffold(
      appBar: AppBar(title: Text("Transaksi Pembelian"), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              makanan.gambar,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.grey[300],
                  child: Icon(Icons.fastfood, size: 60),
                );
              },
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    makanan.namaMakanan,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    controller.formatRupiah(makanan.hargaMakanan),
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(makanan.deskripsi),
                  SizedBox(height: 24),
                  Text(
                    "Jumlah Pembelian",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    controller: controller.jumlahController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Masukkan jumlah makanan",
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      controller.ubahJumlah(value);
                    },
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (controller.jumlah.value <= 0) {
                          Get.snackbar(
                            "Peringatan",
                            "Jumlah pembelian harus lebih dari 0",
                          );
                        } else {
                          controller.hitungTotal(makanan.hargaMakanan);
                        }
                      },
                      child: Text("Bayar"),
                    ),
                  ),
                  SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Obx(
                        () => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Rincian Pembayaran",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Divider(),
                            Text(
                              "Subtotal: ${controller.formatRupiah(controller.subtotal.value)}",
                            ),
                            SizedBox(height: 8),
                            Text(
                              "PPN 5%: ${controller.formatRupiah(controller.ppn.value)}",
                            ),
                            Divider(),
                            Text(
                              "Total Bayar: ${controller.formatRupiah(controller.totalBayar.value)}",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
