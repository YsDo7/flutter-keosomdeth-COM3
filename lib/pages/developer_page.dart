import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class DeveloperPage extends StatelessWidget {
  final String title;
  const DeveloperPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    // ໃຊ້ URL ຂອງຮູບພາບທີ່ທ່ານຕ້ອງການ (ຕ້ອງປ່ຽນແທນລິ້ງນີ້ດ້ວຍລິ້ງຮູບພາບຕົວຈິງຂອງທ່ານ)
    // ປ່ຽນ URL ໃຫ້ເປັນຮູບພາບ placeholder ເພື່ອຄວາມປອດໄພຂອງຂໍ້ມູນ
    const String developerImageUrl = 'https://scontent.fvte2-3.fna.fbcdn.net/v/t39.30808-6/491880006_706656705049501_3989844683837018629_n.jpg?_nc_cat=103&ccb=1-7&_nc_sid=a5f93a&_nc_eui2=AeFwKq7FnAAp3oxoHzLCwFwtVOhdiaMH_lVU6F2Jowf-VUgBzh4p4gG2LLArB-nNo-p3ESwBWLpwXyfm6-pC5OGA&_nc_ohc=gH6iZtqHBYkQ7kNvwHB6Od-&_nc_oc=AdmxrmMoT6bIsv1UOXt2ckgSywMmTGexS6mfWv6fjfGCzkGhfW6fGPdAZsuswFdsstc&_nc_zt=23&_nc_ht=scontent.fvte2-3.fna&_nc_gid=NCRHPrLWhvY8NfodB1iekw&oh=00_AfcrbYWJn10OBkCczWRZQoMG1TUGA7220zpWcibQzBENSA&oe=68FC175B'; 

    return Scaffold(
      appBar: AppBar(
        // **********************************************
        // ຈັດຫົວຂໍ້ຢູ່ກາງ: centerTitle: true
        centerTitle: true,
        // **********************************************
        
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
              // ປ່ຽນເປັນ ClipRRect ເພື່ອໃຫ້ຮູບພາບມີຂອບມົນສີ່ຫຼ່ຽມ
              ClipRRect(
                // ກໍານົດຄວາມມົນຂອງຂອບ (Radius of 12.0)
                borderRadius: BorderRadius.circular(12.0), 
                child: Image.network(
                  developerImageUrl, // ໃຊ້ລິ້ງຮູບພາບ
                  width: 240, // ກໍານົດຂະໜາດສີ່ຫຼ່ຽມ
                  height: 240,
                  fit: BoxFit.cover, // ໃຫ້ຮູບພາບເຕັມພື້ນທີ່ສີ່ຫຼ່ຽມ
                  
                  // ສະແດງຕົວຊີ້ວັດການໂຫຼດ (Loading Indicator) ຂະນະທີ່ກຳລັງໂຫຼດຮູບ
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const SizedBox(
                      width: 240,
                      height: 240,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  },
                  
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
                'ຊື່ ແລະ ນາມສະກຸນ: Keosomdeth',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ),
              const Text(
                'ລະຫັດນັກສຶກສາ: 1000031154',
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
