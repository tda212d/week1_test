import 'package:flutter/material.dart';

void main() {
  runApp(const GameStoreApp());
}

class GameStoreApp extends StatelessWidget {
  const GameStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.grey,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto', // หรือฟอนต์ไทยที่คุณชอบ
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      home: const GameListPage(),
    );
  }
}

// 1. Model สำหรับข้อมูลแผ่นเกม
class GameProduct {
  final String id;
  final String title;
  final String platform;
  final double price;
  final double? originalPrice; // ถ้ามีราคาเดิมแสดงว่าลดราคา
  final String imageUrl;
  final String tag;

  GameProduct({
    required this.id,
    required this.title,
    required this.platform,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    this.tag = '',
  });
}

class GameListPage extends StatelessWidget {
  const GameListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Mock Data ข้อมูลตัวอย่าง
    final List<GameProduct> games = [
      GameProduct(
        id: '1',
        title: 'The Legend of Zelda: Tears of the Kingdom',
        platform: 'Nintendo Switch',
        price: 1890,
        imageUrl: 'images/zela.jpg', // เปลี่ยนเป็น URL รูปจริง
        tag: 'BEST SELLER',
      ),
      GameProduct(
        id: '2',
        title: 'Doom eternal',
        platform: 'PS4',
        price: 2290,
        originalPrice: 2490,
        imageUrl: 'images/Cover_Art_of_Doom_Eternal.jpg',
        tag: 'SALE',
      ),
      GameProduct(
        id: '3',
        title: 'Minec',
        platform: 'PS5 / Xbox',
        price: 1590,
        imageUrl: 'https://placeholder.com/wp-content/uploads/2018/10/placeholder.com-logo1.png',
        tag: 'NEW',
      ),
      GameProduct(
        id: '4',
        title: 'Super Mario Bros. Wonder',
        platform: 'Nintendo Switch',
        price: 1690,
        imageUrl: 'https://placeholder.com/wp-content/uploads/2018/10/placeholder.com-logo1.png',
      ),
      GameProduct(
        id: '5',
        title: 'God of War Ragnarök',
        platform: 'PS5',
        price: 1290,
        originalPrice: 1990,
        imageUrl: 'https://placeholder.com/wp-content/uploads/2018/10/placeholder.com-logo1.png',
        tag: 'SALE',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('GAME STORE'), // สไตล์โลโก้ Uniqlo มักเป็น Text เรียบๆ หรือ Box สีแดง
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // ส่วน Filter / Sort แบบ Uniqlo
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${games.length} ITEMS', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                const Row(
                  children: [
                    Text('FILTER', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(width: 20),
                    Text('SORT', style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
          ),
          // 3. ส่วนรายการสินค้า (Grid View)
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 คอลัมน์ตามสไตล์ Uniqlo
                childAspectRatio: 0.65, // ปรับอัตราส่วน กว้าง:สูง ของการ์ดสินค้า
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: games.length,
              itemBuilder: (context, index) {
                return ProductCard(product: games[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// 4. Widget การ์ดสินค้า (Uniqlo Style)
class ProductCard extends StatelessWidget {
  final GameProduct product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ส่วนรูปภาพ
        Expanded(
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                color: Colors.grey[200], // Placeholder background
                child: Image.network(
                  product.imageUrl, // ใช้ NetworkImage สำหรับโหลดจากเน็ต
                  fit: BoxFit.cover, // ปรับรูปให้เต็มกรอบ (ถ้าเป็นปกเกม อาจใช้ BoxFit.contain ก็ได้)
                  errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.videogame_asset, size: 50, color: Colors.grey),
                ),
              ),
              // Tag มุมซ้ายบน (NEW / SALE)
              if (product.tag.isNotEmpty)
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    color: product.tag == 'SALE' ? Colors.red : Colors.black,
                    child: Text(
                      product.tag,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              // ปุ่มหัวใจ (Favorite)
              const Positioned(
                bottom: 8,
                right: 8,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 16,
                  child: Icon(Icons.favorite_border, size: 18, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // ส่วนรายละเอียด
        Text(
          product.platform,
          style: TextStyle(color: Colors.grey[600], fontSize: 10, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          product.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'THB ${product.price.toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.red, // Uniqlo ใช้สีแดงเน้นราคา
              ),
            ),
            if (product.originalPrice != null) ...[
              const SizedBox(width: 8),
              Text(
                'THB ${product.originalPrice!.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 12,
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                ),
              ),
            ],
          ],
        ),
        // ดาวรีวิว (Optional)
        const SizedBox(height: 4),
        const Row(
          children: [
            Icon(Icons.star, size: 12, color: Colors.black),
            Icon(Icons.star, size: 12, color: Colors.black),
            Icon(Icons.star, size: 12, color: Colors.black),
            Icon(Icons.star, size: 12, color: Colors.black),
            Icon(Icons.star_half, size: 12, color: Colors.black),
            SizedBox(width: 4),
            Text('(125)', style: TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ],
    );
  }
}