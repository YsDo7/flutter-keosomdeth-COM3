import 'package:flutter/material.dart';

import '../widgets/app_drawer.dart';



// ຂໍ້ມູນຈຳລອງ (Hardcode Data)

final List<Map<String, dynamic>> products = [

  {'name': 'ໂທລະສັບມືຖື', 'price': '10,000,000', 'icon': Icons.phone_android},

  {'name': 'ຄອມພິວເຕີ້ພົກພາ', 'price': '35,000,000', 'icon': Icons.laptop},

  {'name': 'ຫູຟັງ', 'price': '2,500,000', 'icon': Icons.headset},

  {'name': 'ໂມງ', 'price': '7,000,000', 'icon': Icons.watch},

];



class ProductPage extends StatelessWidget {

  final String title;

  const ProductPage({super.key, required this.title});



  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        // **********************************************

        // ເພີ່ມ centerTitle: true ເພື່ອຈັດຫົວຂໍ້ຢູ່ກາງ

        centerTitle: true,

        // **********************************************

        

        // ເພີ່ມ backgroundColor ເພື່ອໃສ່ສີແຖບດ້ານເທິງ

        backgroundColor: Colors.blue, // ທ່ານສາມາດປ່ຽນເປັນສີທີ່ທ່ານຕ້ອງການ (ເຊັ່ນ: Colors.blue, Colors.red)

        

        title: Text(title),

      ),

      drawer: const AppDrawer(),

      // ໃຊ້ ListView.builder ເພື່ອສະແດງລາຍການສິນຄ້າ

      body: ListView.builder(

        itemCount: products.length,

        itemBuilder: (context, index) {

          final product = products[index];

          // ListTile ເປັນ Widget ທີ່ໃຊ້ສະແດງລາຍການໄດ້ຢ່າງດີ

          return Card(

            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),

            child: ListTile(

              leading: Icon(product['icon'], color: Colors.blue),

              title: Text(product['name']),

              subtitle: Text('ລາຄາ: ${product['price']} ກີບ'),

              trailing: const Icon(Icons.arrow_forward_ios),

              onTap: () {

                // ຕົວຢ່າງການສະແດງ SnackBar (Widget ເພີ່ມເຕີມ)

                ScaffoldMessenger.of(context).showSnackBar(

                  SnackBar(content: Text('ເລືອກສິນຄ້າ: ${product['name']}')),

                );

              },

            ),

          );

        },

      ),

    );

  }

}

