import 'package:flutter/material.dart';
import 'rumah_adat_page.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF583410),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Kategori Budaya',
          style: TextStyle(
            color: Color(0xFF583410),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            // Row 1
            Row(
              children: [
                Expanded(
                  child: _CategoryItem(
                    icon: Icons.home_outlined,
                    title: 'Rumah Adat',
                    description: 'Uji pengetahuanmu tentang rumah adat tradisional di Pulau Jawa.',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const RumahAdatPage()),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _CategoryItem(
                    icon: Icons.music_note_outlined,
                    title: 'Tarian Adat',
                    description: 'Jelajahi ragam tarian tradisional yang berkembang di Pulau Jawa.',
                    onTap: () {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Row 2
            Row(
              children: [
                Expanded(
                  child: _CategoryItem(
                    icon: Icons.checkroom_outlined,
                    title: 'Baju Adat',
                    description: 'Telusuri ciri khas busana tradisional masyarakat Pulau Jawa.',
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _CategoryItem(
                    icon: Icons.translate,
                    title: 'Bahasa daerah',
                    description: 'Kenali berbagai bahasa daerah yang digunakan di Pulau Jawa.',
                    onTap: () {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Row 3 (single item centered)
            Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: (MediaQuery.of(context).size.width - 44) / 2,
                child: _CategoryItem(
                  icon: Icons.groups_outlined,
                  title: 'Tradisi',
                  description: 'Pahami kebiasaan dan adat istiadat masyarakat di Pulau Jawa.',
                  onTap: () {},
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== WIDGET KATEGORI ITEM =====
class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _CategoryItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 155,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFF583410).withValues(alpha: 0.64),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.13),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 40,
              ),
            ),
            const SizedBox(height: 0),
            // Title
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 0),
            // Description
            Expanded(
              child: Text(
                description,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}