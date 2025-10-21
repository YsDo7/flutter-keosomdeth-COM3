import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Center(
              child: Text(
                'ເມນູນຳໃຊ້',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home: ໜ້າເລີ່ມຕົ້ນ'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('Product: ສະແດງສິນຄ້າ'),
            onTap: () {
              Navigator.pop(context); // ປິດ Drawer
              Navigator.pushReplacementNamed(context, '/product'); // ໄປໜ້າ Product
            },
          ),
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