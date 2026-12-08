import 'package:flutter/material.dart';
import 'package:practice/login.dart';
import 'package:practice/cart.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> products = [
      {
        "name": "Headphone",
        "price": "2000",
        "image": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400",
        "rating": "5.0",
      },
      {
        "name": "Laptop",
        "price": "49999",
        "image": "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400",
        "rating": "4.0",
      },
      {
        "name": "Mobile",
        "price": "12999",
        "image": "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400",
        "rating": "4.5",
      },
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Cart()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => Login()),
                (route) => false,
              );
            },
            child: Text("Logout"),
          ),
        ],
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            child: Center(
              child: Column(
                children: [
                  Image.network(
                    products[index]["image"],
                    width: 120,
                    height: 120,
                  ),
                  Text(products[index]["name"]),
                  Text(products[index]["price"]),
                  Text("Rating ${products[index]["rating"].toString()}"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
