import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart'; // ນຳເຂົ້າ Drawer

class HomePage extends StatelessWidget {
  final String title;
  const HomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true, 
        backgroundColor: Colors.red, 
        
        title: Text(title),
      ),
      drawer: const AppDrawer(),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'ຍຶນດີຕ້ອນຮັບສູ່ໜ້າ Home',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('ໜ້າເລີ່ມຕົ້ນຂອງແອັບ Flutter ຂອງຂ້ອຍ'),
          ],
        ),
      ),
    );
  }
}