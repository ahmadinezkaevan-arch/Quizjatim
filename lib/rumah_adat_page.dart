import 'package:flutter/material.dart';
import 'detail_page.dart';

class RumahAdatPage extends StatelessWidget {
  const RumahAdatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF583410)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Rumah Adat',
          style: TextStyle(
            color: Color(0xFF583410),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF583410)),
            onPressed: () {},
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _RumahAdatItem(
            title: 'Rumah Joglo',
            description:
                'Telusuri keunikan Rumah Joglo yang mencerminkan filosofi dan budaya Jawa.',
            image: 'assets/images/rumahjoglo.png',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DetailPage()),
              );
            },
          ),
          _RumahAdatItem(
            title: 'Rumah Limasan',
            description:
                'Kenali bentuk atap dan fungsi Rumah Limasan dalam kehidupan masyarakat.',
            image: 'assets/images/rumahlimasan.png',
            onTap: () {},
          ),
          _RumahAdatItem(
            title: 'Rumah Tajug',
            description:
                'Uji pengetahuanmu tentang Rumah Tajug dan peranannya dalam budaya Jawa.',
            image: 'assets/images/tajug.png',
            onTap: () {},
          ),
          _RumahAdatItem(
            title: 'Rumah Baduy',
            description:
                'Jelajahi keunikan Rumah Baduy dengan kehidupan sederhana dan alami.',
            image: 'assets/images/baduy.png',
            onTap: () {},
          ),
          _RumahAdatItem(
            title: 'Rumah Kebaya',
            description:
                'Jelajahi keunikan Rumah Kebaya yang menjadi ciri khas masyarakat Betawi.',
            image: 'assets/images/kebayak.png',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

// ===== WIDGET RUMAH ADAT ITEM =====
class _RumahAdatItem extends StatelessWidget {
  final String title;
  final String description;
  final String image;
  final VoidCallback onTap;

  const _RumahAdatItem({
    required this.title,
    required this.description,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 25),
        padding: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          // ===== UBAH SHADOW ITEM =====
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.13),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                image,
                width: 100,
                height: 122,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 100,
                    height: 122,
                    color: const Color(0xFF9B8B7E),
                    child: const Icon(
                      Icons.home,
                      color: Colors.white,
                      size: 40,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween, // 🔥 ini kuncinya
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Color(0xFF583410),
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: TextStyle(
                            color: const Color(
                              0xFF583410,
                            ).withValues(alpha: 0.7),
                            fontSize: 13,
                            height: 1.4,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 5),
                      ],
                    ),
                  ),

                  Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF583410),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'Mulai',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}