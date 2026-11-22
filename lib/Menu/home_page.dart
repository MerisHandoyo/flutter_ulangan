import 'package:flutter/material.dart';
import 'package:flutter_ulangan/controller/list_makanan_controller.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(ListmakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Katalog Makanan"), centerTitle: true),
      body: ListView.builder(
        itemCount: controller.listMakanan.length,
        itemBuilder: (context, index) {
          final makanan = controller.listMakanan[index];

          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              contentPadding: EdgeInsets.all(10),
              leading: Image.network(
                makanan.gambar,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.fastfood, size: 50);
                },
              ),
              title: Text(
                makanan.namaMakanan,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Rp ${makanan.hargaMakanan.toString()}"),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                Get.toNamed('/transaksi', arguments: makanan);
              },
            ),
          );
        },
      ),
    );
  }
}
