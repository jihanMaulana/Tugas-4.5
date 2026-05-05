import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, String>> news = [
    {
      "title": "Teknologi AI Semakin Berkembang",
      "image": "https://picsum.photos/300/200",
      "desc": "AI kini digunakan di berbagai bidang...",
    },
    {
      "title": "Flutter Semakin Populer",
      "image": "https://picsum.photos/301/200",
      "desc": "Banyak developer mulai beralih ke Flutter...",
    },
    {
      "title": "Startup Indonesia Meningkat",
      "image": "https://picsum.photos/302/200",
      "desc": "Ekosistem startup semakin berkembang...",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("News App"), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: news.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(data: news[index]),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔷 Gambar
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.network(
                      news[index]["image"]!,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // 🔷 Judul
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(
                      news[index]["title"]!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
