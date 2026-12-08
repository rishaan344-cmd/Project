import 'package:flutter/material.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Cart"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Card(
                    child: Row(
                      children: [
                        Image.network(
                          "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400",
                          height: 120,
                          width: 120,
                        ),
                        Column(
                          children: [
                            Text("Headphone"),
                            Text("price :2999"),
                            Text("quantity :1"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Card(
                    child: Row(
                      children: [
                        Image.network(
                          "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400",
                          height: 120,
                          width: 120,
                        ),
                        Column(
                          children: [
                            Text("Laptop"),
                            Text("price :49999"),
                            Text("quantity :1"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Card(
                    child: Row(
                      children: [
                        Image.network(
                          "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400",
                          height: 120,
                          width: 120,
                        ),
                        Column(
                          children: [
                            Text("Mobile"),
                            Text("price : 12999"),
                            Text("quantity :1"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Text("Total Price :65997"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
