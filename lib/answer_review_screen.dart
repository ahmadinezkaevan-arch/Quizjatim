import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class AnswerReviewScreen extends StatelessWidget {
  final List<Question> questions;
  final List<String?> userAnswers;

  const AnswerReviewScreen({
    super.key,
    required this.questions,
    required this.userAnswers,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF583410),
      appBar: AppBar(
        backgroundColor: Color(0xFF583410),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Jawaban Anda',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: questions.length,
        itemBuilder: (context, index) {
          Question question = questions[index];
          String? userAnswer = userAnswers[index];
          bool isCorrect = userAnswer == question.correctAnswer;

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Soal
                Text(
                  'Soal ${index + 1}',
                  style: const TextStyle(
                    color: Color(0xFF5D3A1A),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                // Pertanyaan
                Text(
                  question.question,
                  style: TextStyle(
                    color: Color(0xFF5D3A1A).withValues(alpha: 0.85),
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),

                // Opsi Jawaban
                ...question.options.asMap().entries.map((entry) {
                  int optionIndex = entry.key;
                  String option = entry.value;
                  String prefix = String.fromCharCode(65 + optionIndex);

                  bool isUserAnswer = userAnswer == option;
                  bool isCorrectAnswer = option == question.correctAnswer;

                  Color containerColor = Colors.white;
                  Color borderColor = const Color(0xFFE0E0E0);
                  Color textColor = const Color(0xFF5D3A1A);
                  Widget? trailingIcon;

                  if (isUserAnswer && isCorrect) {
                    // Jawaban user benar
                    containerColor = Colors.white;
                    borderColor = const Color(0xFF4CAF50);
                    trailingIcon = Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4CAF50),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    );
                  } else if (isUserAnswer && !isCorrect) {
                    // Jawaban user salah
                    containerColor = Colors.white;
                    borderColor = const Color(0xFFF44336);
                    trailingIcon = Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF44336),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 16,
                      ),
                    );
                  } else if (isCorrectAnswer && !isCorrect) {
                    // Jawaban yang benar (ketika user salah)
                    borderColor = const Color(0xFF4CAF50);
                    trailingIcon = Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4CAF50),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    );
                  }

                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: containerColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderColor, width: 2),
                    ),
                    child: Row(
                      children: [
                        Text(
                          '$prefix. ',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            option,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        if (trailingIcon != null) ...[
                          const SizedBox(width: 8),
                          trailingIcon,
                        ],
                      ],
                    ),
                  );
                }).toList(),
              ],
            ),
          );
        },
      ),
    );
  }
}