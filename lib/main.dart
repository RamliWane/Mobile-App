import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // biar tulisan debug ilang
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  // Data produk dummy (sementara)
  final List<Map<String, dynamic>> products = [
    {
      "name": "Nikon 600D Mirrorless",
      "price": 344.99,
      "image": "https://www.upload.ee/image/18477312/dress_4.png",
      "recommendations": 201,
    },
    {
      "name": "WJPILIS Smart Wrist Watch",
      "price": 199.99,
      "image": "https://www.upload.ee/image/18477306/dress_2.png",
      "recommendations": 184,
    },
    {
      "name": "Echo Dot Kids Edition",
      "price": 299.99,
      "image": "https://www.upload.ee/image/18477335/T_sirt_3.png",
      "recommendations": 410,
    },
    {
      "name": "Amazon Echo Look",
      "price": 349.49,
      "image": "https://www.upload.ee/image/18477309/dress_3.png",
      "recommendations": 474,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Bagian AppBar
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            debugPrint("Menu dibuka");
          },
        ),
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search",
              hintStyle: const TextStyle(color: Colors.grey),
              border: InputBorder.none,
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
            ),
            onChanged: (value) {
              debugPrint("Ketik: $value");
            },
          ),
        ),
      ),

      // Bagian Body (List Produk)
      body: ListView.builder(
        itemCount: products.length, // jumlah produk
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            name: product["name"],
            price: product["price"],
            imageUrl: product["image"],
            recommendations: product["recommendations"],
          );
        },
      ),
    );
  }
}

// Widget Card Produk
class ProductCard extends StatelessWidget {
  final String name;
  final double price;
  final String imageUrl;
  final int recommendations;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.recommendations,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10), // jarak antar card
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15), // sudut tumpul
      ),
      elevation: 5, // bayangan
      child: Padding(
        padding: const EdgeInsets.all(12.0), // jarak dalam card
        child: Row(
          children: [
            // Gambar Produk
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 15),

            // Detail Produk
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text(
                    "\$${price.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 15,
                        color: Colors.blue,
                        fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.people, size: 18, color: Colors.grey),
                      const SizedBox(width: 5),
                      Text("+$recommendations recommendations",
                          style: TextStyle(color: Colors.grey[600])),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CupertinoNavigationBar(
//         middle:Center(
//            child : Image.asset('assets/image/asset_tulisan.jpg',
//             width: 200, // opsional
//             height: 200, // opsional
//            ),
//         )
//       ),
     
     
     
     
//       // body: ListView(
//       //   children: [
//       //     ListTile(
//       //       leading: CircleAvatar(
//       //         child: Icon(Icons.person)),
//       //         title:Text('Ramli'),
//       //         subtitle : Text('Solutions Architect'),
//       //        ),
//       //        Card(
//       //         child: Padding(
//       //           padding: const EdgeInsets.all(8.0),
//       //           child: Row(
//       //             children: [
//       //             CircleAvatar(
//       //               child: Icon(Icons.person)),
//       //               Padding(
//       //                 padding: const EdgeInsets.only(right: 8.0,), 
//       //                  child: Column(
//       //                   children: [
//       //                   Text('Ramli'),
//       //                   Text('Solutions Architect')
//       //               ])
//       //             ),
//       //           ]),
//       //         )
//       //        )
//       //     ],
//       //   ),
//     );
//   }
// }
