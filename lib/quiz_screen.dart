import 'package:flutter/material.dart';
import 'result_screen.dart';

// ==================== MODEL QUESTION ====================
class Question {
  final String question;
  final List<String> options;
  final String correctAnswer;

  Question({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

// ==================== QUIZ DATA ====================
class QuizData {
  static List<Question> getQuestions() {
    return [
      Question(
        question: "Rumah adat Joglo berasal dari provinsi mana?",
        options: ["Bali", "Jawa Tengah", "Sumatra barat", "Kalimantan Timur"],
        correctAnswer: "Jawa Tengah",
      ),
      Question(
        question: "Tiang utama pada rumah Joglo disebut ...",
        options: ["Soko guru", "Tiang adat", "Tiang utama", "Penyangga rumah"],
        correctAnswer: "Soko guru",
      ),
      Question(
        question: "Fungsi rumah Joglo pada masa lalu adalah sebagai?",
        options: [
          "Gudang",
          "Tempat ibadah",
          "Rumah tinggal dan acara adat",
          "Pasar",
        ],
        correctAnswer: "Rumah tinggal dan acara adat",
      ),
      Question(
        question: "Ciri khas utama rumah Joglo terletak pada bagian?",
        options: ["Dinding", "Lantai", "Atap", "Pintu"],
        correctAnswer: "Atap",
      ),
      Question(
        question: "Pada masa lalu, rumah Joglo umumnya dimiliki oleh?",
        options: ["Petani", "Kaum bangsawan", "Nelayan", "Buruh"],
        correctAnswer: "Kaum bangsawan",
      ),
    ];
  }
}

// ==================== QUIZ SCREEN ====================
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  List<Question> questions = QuizData.getQuestions();
  String? selectedAnswer;
  List<String?> userAnswers = []; // Menyimpan semua jawaban user

  @override
  void initState() {
    super.initState();
    // Inisialisasi list jawaban dengan null
    userAnswers = List.filled(questions.length, null);
  }

  void checkAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
    });
  }

  void nextQuestion() {
    if (selectedAnswer == null) return;

    // Simpan jawaban user
    userAnswers[currentQuestionIndex] = selectedAnswer;

    if (selectedAnswer == questions[currentQuestionIndex].correctAnswer) {
      setState(() {
        correctAnswers++;
      });
    }

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswer = null;
      });
    } else {
      // Navigasi ke halaman hasil dengan data jawaban
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            correctAnswers: correctAnswers,
            totalQuestions: questions.length,
            questions: questions,
            userAnswers: userAnswers,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Question currentQuestion = questions[currentQuestionIndex];

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 130,
        backgroundColor: Colors.white,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            SizedBox(height: 90),
            Text(
              'Rumah Joglo',
              style: TextStyle(
                color: Color(0xFF583410),
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: 380,
          margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: const Color(0xFF5D3A1A),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.13),
                blurRadius: 12,
                offset: const Offset(0, 6),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Rumah Joglo
              Container(
                alignment: Alignment.topCenter,
                width: double.infinity,
                padding: const EdgeInsets.only(left: 20, right: 20, top: 0),
                decoration: BoxDecoration(
                  color: const Color(0xFF5D3A1A),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 0),
                    const Text(
                      'Soal',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    Text(
                      '${currentQuestionIndex + 1}/${questions.length}',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Progress bar
                    Container(
                      height: 4,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor:
                            (currentQuestionIndex + 1) / questions.length,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Soal
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.13),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Text(
                  currentQuestion.question,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    color: const Color(0xFF5D3A1A),
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 55),

              // Pilihan jawaban
              ...currentQuestion.options.asMap().entries.map((entry) {
                int idx = entry.key;
                String option = entry.value;
                bool isSelected = selectedAnswer == option;
                String prefix = String.fromCharCode(65 + idx); // A, B, C, D

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: const Color(0xFF5D3A1A),
                    child: InkWell(
                      onTap: () => checkAnswer(option),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF5D3A1A)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF5D3A1A),
                            width: isSelected ? 2 : 1.5,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              child: Center(
                                child: Text(
                                  prefix,
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF5D3A1A),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                option,
                                style: TextStyle(
                                  fontSize: 20,
                                  color: isSelected
                                      ? Colors.white
                                      : const Color(0xFF5D3A1A),
                                  fontWeight: isSelected
                                      ? FontWeight.w500
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
              const SizedBox(height: 50),

              // Tombol Selanjutnya
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: selectedAnswer != null ? nextQuestion : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    disabledBackgroundColor: Colors.white.withValues(
                      alpha: 0.4,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        currentQuestionIndex < questions.length - 1
                            ? 'Selanjutnya'
                            : 'Selesai',
                        style: const TextStyle(
                          color: const Color(0xFF5D3A1A),
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        color: const Color(0xFF5D3A1A),
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}