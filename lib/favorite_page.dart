import 'package:flutter/material.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    const brownColor = Color(0xFF6B3E0E);

    return Scaffold(
      backgroundColor: Colors.white,

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: brownColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Favorit',
          style: TextStyle(
            color: brownColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      // BODY
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.mail_outline,
              size: 90,
              color: brownColor,
            ),
            SizedBox(height: 16),
            Text(
              'Kamu belum menambahkan\nkuis ke daftar favorit.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: brownColor,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
