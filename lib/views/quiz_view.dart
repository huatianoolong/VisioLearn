import 'package:flutter/material.dart';
import '../models/quiz.dart';
import '../app_localizations.dart';
import '../widgets/header_widget.dart';
import '../widgets/app_container_widget.dart';

class QuizView extends StatefulWidget {
  final Quiz quiz;
  final VoidCallback onBack;
  final VoidCallback returnHome;

  const QuizView({
    Key? key,
    required this.quiz,
    required this.onBack,
    required this.returnHome,
  }) : super(key: key);

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  int? _selectedIndex;
  bool _isAnswered = false;

  void _handleSelect(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedIndex = index;
      _isAnswered = true;
    });
  }

  bool get _isCorrect => _selectedIndex == widget.quiz.correctIndex;

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final size = MediaQuery.of(context).size;
    final horizontalPadding = size.width * 0.05;

    return AppContainerWidget(
    hasScrolling: false, 
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeaderWidget(
          title: loc.get('quiz_title'),
          actions: [
            HeaderAction(
              icon: Icons.arrow_back,
              onPressed: widget.onBack,
            ),
          ],
        ),

        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(horizontalPadding, 24, horizontalPadding, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1FAE5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      loc.get('knowledge_check'),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF059669),
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 30),

                // Question card
                Container(
                  padding: EdgeInsets.all(size.width * 0.06),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFF1F5F9)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.quiz.question,
                        style: TextStyle(
                          fontSize: size.width * 0.045, 
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Options
                      ...List.generate(widget.quiz.options.length, (idx) {
                        Color borderColor = const Color(0xFFF1F5F9);
                        Color bgColor = const Color(0xFFF8FAFC);
                        Color textColor = const Color(0xFF1E293B);
                        Widget? icon;

                        if (_isAnswered) {
                          if (idx == widget.quiz.correctIndex) {
                            borderColor = const Color(0xFFA8DF8E);
                            bgColor = const Color(0xFFDFFFD0);
                            textColor = const Color(0xFF047857);
                            icon = const Icon(Icons.check_circle,
                                color: Color(0xFF10B981), size: 20);
                          } else if (idx == _selectedIndex) {
                            borderColor = const Color(0xFFEF4444);
                            bgColor = const Color(0xFFFEE2E2);
                            textColor = const Color(0xFFB91C1C);
                            icon = const Icon(Icons.cancel,
                                color: Color(0xFFEF4444), size: 20);
                          } else {
                            textColor = const Color(0xFF94A3B8);
                          }
                        } else if (_selectedIndex == idx) {
                          borderColor = const Color(0xFF4F46E5);
                          bgColor = const Color(0xFFEEF2FF);
                          textColor = const Color(0xFF4338CA);
                        }

                        return GestureDetector(
                          onTap:
                              _isAnswered ? null : () => _handleSelect(idx),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: EdgeInsets.symmetric(
                              horizontal: 16, 
                              vertical: size.height * 0.015,
                            ),
                            decoration: BoxDecoration(
                              color: bgColor,
                              border:
                                  Border.all(color: borderColor, width: 2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.quiz.options[idx],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                                if (icon != null) icon,
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                if (_isAnswered) ...[
                  const SizedBox(height: 24),

                  // Result feedback
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _isCorrect
                          ? const Color(0xFFDFFFD0)
                          : const Color(0xFFFEE2E2),
                      border: Border.all(
                        color: _isCorrect
                            ? const Color(0xFFA8DF8E)
                            : const Color(0xFFFCA5A5),
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isCorrect ? loc.get('correct') : loc.get('incorrect'),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: _isCorrect
                                ? const Color(0xFF047857)
                                : const Color(0xFFB91C1C),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.quiz.explanation,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  Center(
                    child: Material(
                      color: const Color(0xFF60B5FF),
                      borderRadius: BorderRadius.circular(32),
                      child: InkWell(
                        onTap: widget.returnHome,
                        borderRadius: BorderRadius.circular(32),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 16),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.home, color: Colors.white),
                              SizedBox(width: 12),
                              Text(
                                loc.get('returnHome_button'),
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
}
