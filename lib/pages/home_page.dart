import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart'; // ນຳເຂົ້າ Drawer

class HomePage extends StatelessWidget {
  final String title;
  const HomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar
      appBar: AppBar(
        // **********************************************
        // ເພີ່ມ centerTitle: true ເພື່ອຈັດຫົວຂໍ້ຢູ່ກາງ
        centerTitle: true, 
        // **********************************************
        
        // ເພີ່ມ backgroundColor ເຂົ້າມານີ້
        backgroundColor: Colors.red, // ປ່ຽນເປັນສີແດງຕາມທີ່ທ່ານໄດ້ກຳນົດໄວ້
        
        title: Text(title),
      ),
      // Drawer
      drawer: const AppDrawer(),
      // ເນື້ອຫາຂອງໜ້າ (ໃຊ້ Container, Center, Text ເປັນ Widget ພື້ນຖານ)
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