import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'kategori_page.dart';
import 'favorite_page_isi.dart';
import 'profil_page.dart';
import 'search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 57),
            _buildHeaderBanner(context),
            const SizedBox(height: 14),
            _buildKategoriSection(context),
            const SizedBox(height: 22),
            _buildQuizTerkiniSection(context), // ✅ hanya ini yang berubah
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ================= HEADER (TIDAK DIUBAH) =================
  Widget _buildHeaderBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/images/backgroundatas.jpeg'),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Tes Wawasan Budaya Jawa',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Uji seberapa dalam pengetahuanmu tentang\nkebudayaan yang ada di Jawa',
            style: TextStyle(fontSize: 16, color: Colors.white, height: 1.5),
          ),
          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DetailPage()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6A3E12),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 6,
            ),
            child: const Text(
              'Mulai Sekarang',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= KATEGORI (TIDAK DIUBAH) =================
  Widget _buildKategoriSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Kategori',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF583410),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CategoryPage(),
                    ),
                  );
                },
                child: const Text(
                  'lihat semua',
                  style: TextStyle(fontSize: 14, color: Color(0xFF583410)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildKategoriCard(
                  'Rumah Adat',
                  'assets/images/rumahjoglo.png',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildKategoriCard(
                  'Tarian Adat',
                  'assets/images/tarian.png',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildKategoriCard(
                  'Pakaian Adat',
                  'assets/images/pakaianadat.png',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKategoriCard(String title, String imagePath) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF583410).withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(imagePath, fit: BoxFit.cover),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Color(0xFF583410).withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= QUIZ TERKINI (SUDAH DIGANTI MODEL RUMAH ADAT) =================
  Widget _buildQuizTerkiniSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quiz Terkini',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B4423),
            ),
          ),
          const SizedBox(height: 20),

          _buildQuizItem(
            context,
            title: 'Rumah Joglo',
            description: 'Uji pengetahuan mu mengenai rumah Joglo!',
            image: 'assets/images/rumahjoglo.png',
          ),

          _buildQuizItem(
            context,
            title: 'Pakaian Adat',
            description:
                'Kenali jenis - jenis pakaian adat dari berbagai daerah di pulau Jawa.',
            image: 'assets/images/pakaianadat.png',
          ),

          _buildQuizItem(
            context,
            title: 'Tarian Adat',
            description: 'Seberapa kenal kamu dengan tarian adat Jawa?',
            image: 'assets/images/tarianadat.png',
          ),

          _buildQuizItem(
            context,
            title: 'Bahasa Daerah',
            description: 'Kenali keberagaman bahasa daerah di Pulau Jawa.',
            image: 'assets/images/bhsadar.png',
          ),

          _buildQuizItem(
            context,
            title: 'Tradisi',
            description:
                'Perdalam pengetahuanmu tentang tradisi masyarakat Jawa.',
            image: 'assets/images/tradisi.jpeg',
          ),
        ],
      ),
    );
  }

  Widget _buildQuizItem(
    BuildContext context, {
    required String title,
    required String description,
    required String image,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DetailPage()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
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
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                image,
                width: 100,
                height: 122,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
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
                      color: const Color(0xFF583410).withValues(alpha: 0.7),
                      fontSize: 13,
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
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




//







class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const PencarianPage(),
    const FavoritePageIsi(),
    const ProfilePage(),
  ];

  static const Color brownColor = Color(0xFF583410); //0xFF6B3E0E

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      // ===== CUSTOM NAVBAR =====
      bottomNavigationBar: (_currentIndex == 0 || _currentIndex == 1 ||_currentIndex == 2 || _currentIndex == 3) ? SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: brownColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _navItem(Icons.home, 0),
              _navItem(Icons.search, 1),
              _navItem(Icons.bookmark, 2),
              _navItem(Icons.person, 3),
            ],
          ),
        ),
      ) : null,
    );
  }

  // ===== NAV ITEM =====
  Widget _navItem(IconData icon, int index) {
    final bool isActive = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 24,
          color: isActive ? brownColor : Colors.white,
        ),
      ),
    );
  }
}
