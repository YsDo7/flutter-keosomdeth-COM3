import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          // DrawerHeader: ສ່ວນຫົວຂອງ Drawer
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            // **********************************************
            // ຫໍ່ Text ດ້ວຍ Center ເພື່ອຈັດໃຫ້ຢູ່ກາງທັງລວງກວ້າງ ແລະ ລວງສູງ
            child: Center(
              child: Text(
                'ເມນູນຳໃຊ້',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            // **********************************************
          ),
          // Home Menu
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home: ໜ້າເລີ່ມຕົ້ນ'),
            onTap: () {
              Navigator.pop(context); // ປິດ Drawer
              Navigator.pushReplacementNamed(context, '/'); // ໄປໜ້າ Home
            },
          ),
          // Product Menu
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('Product: ສະແດງສິນຄ້າ'),
            onTap: () {
              Navigator.pop(context); // ປິດ Drawer
              Navigator.pushReplacementNamed(context, '/product'); // ໄປໜ້າ Product
            },
          ),
          // Developer Menu
          ListTile(
            leading: const Icon(Icons.code),
            title: const Text('Developer: ຂໍ້ມູນນັກພັດທະນາ'),
            onTap: () {
              Navigator.pop(context); // ປິດ Drawer
              Navigator.pushReplacementNamed(context, '/developer'); // ໄປໜ້າ Developer
            },
          ),
        ],
      ),
    );
  }
}