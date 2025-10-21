import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class DeveloperPage extends StatelessWidget {
  final String title;
  const DeveloperPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    // **********************************************
    // ປ່ຽນຈາກ URL ເປັນ path ຂອງຮູບພາບໃນເຄື່ອງ (Asset Path)
    // ໃຫ້ແນ່ໃຈວ່າໄດ້ເພີ່ມ assets/images/ ໃນ pubspec.yaml ແລ້ວ
    const String developerImagePath = 'assets/dodo.jpg'; 
    // **********************************************

    return Scaffold(
      appBar: AppBar(
        // ຈັດຫົວຂໍ້ຢູ່ກາງ: centerTitle: true
        centerTitle: true,
        
        // ເພີ່ມ backgroundColor ເພື່ອໃສ່ສີແຖບດ້ານເທິງ
        backgroundColor: Colors.deepPurple, // ປ່ຽນສີເປັນສີມ່ວງ
        
        title: Text(title),
      ),
      drawer: const AppDrawer(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // ປ່ຽນຈາກ Image.network ເປັນ Image.asset
              ClipRRect(
                // ກໍານົດຄວາມມົນຂອງຂອບ (Radius of 12.0)
                borderRadius: BorderRadius.circular(12.0), 
                child: Image.asset( // <--- ປ່ຽນເປັນ Image.asset
                  developerImagePath, // ໃຊ້ Asset Path
                  width: 240, // ກໍານົດຂະໜາດສີ່ຫຼ່ຽມ
                  height: 240,
                  fit: BoxFit.cover, // ໃຫ້ຮູບພາບເຕັມພື້ນທີ່ສີ່ຫຼ່ຽມ
                  
                  // **ໝາຍເຫດ:** Image.asset ບໍ່ຈຳເປັນຕ້ອງມີ loadingBuilder
                  // ແຕ່ສາມາດມີ errorBuilder ໄດ້ຖ້າຕ້ອງການຈັດການເມື່ອໂຫຼດຜິດພາດ.
                  
                  // ໄອຄອນສຳຮອງເມື່ອໂຫຼດຜິດພາດ (ສະແດງເປັນສີ່ຫຼ່ຽມແທນ)
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 240,
                      height: 240,
                      decoration: BoxDecoration(
                        color: Colors.deepPurple[100],
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 100,
                        color: Colors.deepPurple,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              
              // ຂໍ້ມູນສ່ວນຕົວ
              const Text(
                'ຊື່ ແລະ ນາມສະກຸນ: Keosomdeth Keovanpheng',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ),
              const Text(
                'ລະຫັດນັກສຶກສາ: 10009578',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              
              // ຂໍ້ມູນຕິດຕໍ່ (Email)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Icon(Icons.email, color: Colors.red),
                  const SizedBox(width: 10),
                  const Text('Email: keosomdeth99@gmail.com'),
                ],
              ),
              const SizedBox(height: 10),
              
              // ຂໍ້ມູນຕິດຕໍ່ (Phone)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Icon(Icons.phone, color: Colors.green),
                  const SizedBox(width: 10),
                  const Text('ເບີ: 20 96511375'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}