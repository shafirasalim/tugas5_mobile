import 'package:flutter/material.dart';
import 'package:tugas5/Model/menu.dart';
import 'package:tugas5/Screen/detail.dart';

class Halaman extends StatelessWidget {
  const Halaman({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Navigasi Antar Halaman", home: Dashboard());
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    Menu menu = Menu();
    List<String> products = menu.product;
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Dashboard"),
        backgroundColor: const Color.fromARGB(255, 125, 166, 255),
        centerTitle: true,
      ),
      body: Center(
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ListTile(
              title: Text(product),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => detail(product: menu, i: index),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
