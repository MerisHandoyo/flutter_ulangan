import 'package:flutter_ulangan/pages/keranjang_page.dart';
import 'package:flutter_ulangan/pages/login_page.dart';
import 'package:flutter_ulangan/pages/main_menu_page.dart';
import 'package:flutter_ulangan/pages/transaksi_page.dart';
import 'package:get/get.dart';

class Routes {
  static const String main_menu = "/main_menu";
  static const String login_page = "/login_page";
  static const String transaksi = "/transaksi";
   static const String keranjang = "/keranjang";


  static final myPages=[
    GetPage(name: main_menu, page: ()=> MainMenuPage()),
    GetPage(name: login_page, page: ()=> LoginPage()),
    GetPage(name: transaksi, page: () => TransaksiPage()),
    GetPage(name: keranjang, page: () => KeranjangPage()),
    ];
}