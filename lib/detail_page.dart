import 'dart:ui';

import 'package:flutter/material.dart';
import 'leaderboard_page.dart';
import 'quiz_screen.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ===== HEADER IMAGE =====
          Stack(
            children: [
              // img
              Container(
                height: 280,
                width: 440,
                child: Image.asset(
                  'assets/images/rumahjoglo.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Color(0xFF583410),
                    );
                  },
                ),
              ),
              
              // Bottom rounded corner
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 30,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                ),
              ),
              
              // tmbl kmbl
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFF583410),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // content
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  // jdl
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Rumah Joglo',
                            style: TextStyle(
                              color: Color(0xFF583410),
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // views
                        Row(
                          children: [
                            const Icon(
                              Icons.play_circle_outline,
                              color: Color(0xFF583410),
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '123',
                              style: TextStyle(
                                color: const Color(0xFF583410).withValues(alpha: 0.7),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 16),
                        // fvrt
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                          child: Row(
                            children: [
                              Icon(
                                isFavorite ? Icons.bookmark : Icons.bookmark_border,
                                color: Colors.yellow,
                                size: 20,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '789',
                                style: TextStyle(
                                  color: const Color(0xFF583410).withValues(alpha: 0.7),
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 15),
                  
                    const Text(
                      'Deskripsi',
                      style: TextStyle(
                        color: Color(0xFF583410),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: 5),
                    
                    // dsk
                    Text(
                      'Rumah Joglo adalah rumah adat khas masyarakat Jawa yang identik dengan bentuk atap bertingkat dan keberadaan saka guru (empat tiang utama) sebagai penopang bangunan. Rumah ini melambangkan status sosial, kewibawaan, dan nilai filosofi kehidupan masyarakat Jawa.\n\n'
                      'Struktur Rumah Joglo umumnya terdiri dari beberapa bagian, seperti pendopo (ruang terbuka untuk menerima tamu), pringgitan, dan dalem sebagai ruang utama keluarga. Selain berfungsi sebagai tempat tinggal, Rumah Joglo juga sering digunakan untuk kegiatan adat, pertemuan, dan upacara tradisional.\n\n'
                      'Material bangunan Rumah Joglo biasanya terbuat dari kayu jati dengan ukiran khas Jawa yang sarat makna simbolis, mencerminkan keharmonisan antara manusia, alam, dan Sang Pencipta.',
                      style: TextStyle(
                        color: const Color(0xFF583410).withValues(alpha: 0.8),
                        fontSize: 15,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // share & mainkan
                    Row(
                      children: [
                        // share
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LeaderboardPage(),
                              ),
                            );
                          },
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.share_outlined,
                              color: Color(0xFF583410),
                              size: 35,
                            ),
                          ),
                        ),
                        const SizedBox(width: 0),
                        // Favorite Button
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              isFavorite ? Icons.bookmark : Icons.bookmark_border,
                              color: Colors.yellow,
                              size: 40,
                            ),
                          ),
                        ),
                        const SizedBox(width: 120),
                        // Play Button
                        Expanded(
                          child: SizedBox(
                            height: 56,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const QuizScreen()),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF583410),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                'Mainkan',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}