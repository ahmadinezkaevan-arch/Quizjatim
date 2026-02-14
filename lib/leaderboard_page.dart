import 'package:flutter/material.dart';

class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFFF5F1E8),
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF6B3E11)),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      title: const Text(
        
        'Papan Peringkat',
        style: TextStyle(
          color: Color(0xFF6B3E11),
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
    ),
    body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // ===== PODIUM IMAGE =====
            Image.asset(
              "assets/images/peringkat.png",
              width: 376,
              height: 298,
            ),

            const SizedBox(height: 20),

            // ===== LIST RANKING =====
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: const [
                  RankTile(rank: 1, name: "Ralph Edwards", score: 100),
                  RankTile(rank: 2, name: "Cameron Williamson", score: 90),
                  RankTile(rank: 3, name: "Darlene R...(Anda)", score: 80),
                  RankTile(rank: 4, name: "Robert Fox", score: 70),
                  RankTile(rank: 5, name: "Guy Hawkins", score: 60),
                  RankTile(rank: 6, name: "Kristin Watson", score: 50),
                  RankTile(rank: 7, name: "Annika Connor", score: 40),
                  RankTile(rank: 8, name: "Russel benet", score: 30),
                  RankTile(rank: 9, name: "Lottie West", score: 20),
                  RankTile(rank: 10, name: "Guy Shah", score: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RankTile extends StatelessWidget {
  final int rank;
  final String name;
  final int score;

  const RankTile({
    Key? key,
    required this.rank,
    required this.name,
    required this.score,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(
            rank.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.brown,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.brown,
              ),
            ),
          ),
          Text(
            score.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.brown,
            ),
          ),
        ],
      ),
    );
  }
}
