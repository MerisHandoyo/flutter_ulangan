import 'package:flutter/material.dart';
import 'package:flutter_ulangan/controller/transaksi_controller.dart';
import 'package:get/get.dart';

class KeranjangPage extends StatelessWidget {
  KeranjangPage({super.key});

  final controller = Get.find<TransaksiController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Keranjang Belanja"), centerTitle: true),
      body: Obx(() {
        if (controller.keranjang.isEmpty) {
          return Center(child: Text("Keranjang masih kosong"));
        }
        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: controller.keranjang.length,
                itemBuilder: (context, index) {
                  final makanan = controller.keranjang[index];
                  return Card(
                    margin: EdgeInsets.all(10),
                    child: ListTile(
                      leading: Image.network(
                        makanan.gambar,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.fastfood, size: 40);
                        },
                      ),
                      title: Text(
                        makanan.namaMakanan,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(controller.formatRupiah(makanan.hargaMakanan)),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  controller.kurangiJumlah(index);
                                },
                                icon: Icon(Icons.remove_circle),
                              ),
                              Text(controller.jumlahBarang[index].toString()),
                              IconButton(
                                onPressed: () {
                                  controller.tambahJumlah(index);
                                },
                                icon: Icon(Icons.add_circle),
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          controller.hapusBarang(index);
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ),
                  );
                },
              ),
            ),
            Card(
              margin: EdgeInsets.all(12),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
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
                    for (int i = 0; i < controller.keranjang.length; i++)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                "${controller.keranjang[i].namaMakanan} (${controller.jumlahBarang[i]}x)",
                              ),
                            ),
                            Text(
                              controller.formatRupiah(
                                controller.hitungTotalMakanan(i),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Divider(),
                    SizedBox(height: 5),
                    Text(
                      "Subtotal: ${controller.formatRupiah(controller.subtotal.value)}",
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Diskon: -${controller.formatRupiah(controller.diskon.value)}",
                      style: TextStyle(color: Colors.green),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "PPN 5%: ${controller.formatRupiah(controller.ppn.value)}",
                    ),
                    Divider(),
                    Text(
                      "Total Bayar: ${controller.formatRupiah(controller.totalBayar.value)}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.defaultDialog(
                            title: "Konfirmasi Pembayaran",
                            middleText:
                                "Total pembayaran: ${controller.formatRupiah(controller.totalBayar.value)}",
                            textConfirm: "Bayar",
                            textCancel: "Batal",
                            confirmTextColor: Colors.white,
                            onConfirm: () {
                              controller.kosongkanKeranjang();
                              Get.back();
                              Get.back();
                              Get.snackbar(
                                "Pembayaran Berhasil!",
                                "Terima kasih, pesanan kamu berhasil dibayar.",
                                snackPosition: SnackPosition.TOP,
                                backgroundColor: Colors.green,
                                colorText: Colors.white,
                              );
                            },
                          );
                        },
                        child: Text("Bayar Sekarang"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
