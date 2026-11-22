
import 'package:flutter_ulangan/models/makanan_model.dart';
import 'package:get/get.dart';

class ListmakananController extends GetxController {
  List<MakananModel> listMakanan = [
    MakananModel(
      namaMakanan: "Nasi Goreng",
      hargaMakanan: 15000,
      gambar: "https://assets.tmecosys.com/image/upload/t_web_rdp_recipe_584x480_1_5x/img/recipe/ras/Assets/ae6d7be8ee924ba32b6175d12b7cfdac/Derivates/7c281c92d3d1501691729e4e45136927a11fe847.jpg?q=80&w=500",
      deskripsi: "Nasi goreng kencur kemangi yang harum dan gurih, disajikan hangat dengan aroma rempah kencur yang khas serta kesegaran daun kemangi.",
    ),
    MakananModel(
      namaMakanan: "Mie Goreng",
      hargaMakanan: 12000,
      gambar: "https://asset.kompas.com/crops/Uw7qs0cD9gtVobj8zf5OJLNB3jM=/52x28:954x629/1200x800/data/photo/2020/11/19/5fb641f087a66.jpg?q=80&w=500",
      deskripsi: "Mie goreng saus tiram yang gurih dan lezat, diolah dengan paduan saus tiram kental, tumisan sayuran segar, dan bumbu manis gurih yang meresap sempurna.",
    ),
    MakananModel(
      namaMakanan: "Ayam Bakar",
      hargaMakanan: 20000,
      gambar: "https://asset.kompas.com/crops/WTuA1Jn_cJEFlr9UgBhA-72n8yI=/3x0:700x465/1200x800/data/photo/2020/12/30/5fec5602f116e.jpg?q=80&w=500",
      deskripsi: "Ayam bakar kecap khas Indonesia dengan olesan bumbu manis gurih yang dibakar hingga kecokelatan dan kaya rasa khas aroma arang.",
    ),
    MakananModel(
      namaMakanan: "Sate",
      hargaMakanan: 18000,
      gambar: "https://asset.kompas.com/crops/BJdOTeUCdwHWS6ImI9qDnf3s8nI=/0x0:1000x667/1200x800/data/photo/2023/12/19/6580e31d4d33e.jpeg?q=80&w=500",
      deskripsi: "Sate ayam khas Dapur Kobe yang dipanggang sempurna, disiram bumbu kacang kental yang gurih manis serta irisan bawang merah dan cabai.",
    ),
    MakananModel(
      namaMakanan: "Nasi Padang",
      hargaMakanan: 16000,
      gambar: "https://thumbs.dreamstime.com/b/nasi-padang-indonesian-food-west-sumatera-nasi-padang-typical-minangkabau-dish-form-steamed-rice-417610125.jpg?q=80&w=500",
      deskripsi: "Sajian khas Minangkabau berupa nasi putih hangat yang dilengkapi lauk pauk kaya rempah, gulai santan, daun singkong rebus, dan sambal hijau khas Padang.",
    ),
  ];
}
