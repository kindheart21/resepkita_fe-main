import 'package:flutter/material.dart';
import 'feature/admin/presentation/pages/category/kategori_page.dart';



class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KategoriPage(),
    );
  }
}