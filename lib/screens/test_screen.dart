import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/test_provider.dart';
import '../services/ad_service.dart';
import '../localization/app_localizations.dart';
import '../theme/app_theme.dart';
import 'result_screen.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen>
    with SingleTickerProviderStateMixin {
  String? _selectedOption;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectOption(String option, TestProvider provider) {
    setState(() {
      _selectedOption = option;
    });

    _animationController.forward().then((_) {
      _animationController.reverse();

      Future.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;

        provider.answerQuestion(option);

        setState(() {
          _selectedOption = null;
        });

        if (provider.isTestComplete) {
          final result = provider.calculateResult();
          if (!mounted) return;

          // Show interstitial ad after quiz completion, before showing result.
          AdService.instance.showInterstitialAd(
            onComplete: () {
              if (!mounted) return;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultScreen(result: result),
                ),
              );
            },
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;

    return Scaffold(
      backgroundColor: AppTheme.bgLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Consumer<TestProvider>(
            builder: (context, provider, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: AppTheme.candyGradient,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      '${provider.currentQuestionIndex + 1} / ${provider.totalQuestions}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<TestProvider>(
        builder: (context, provider, child) {
          final question = provider.currentQuestion;
          final progress = provider.progress;

          return SafeArea(
            child: Column(
              children: [
                // Progress Bar
                Container(
                  height: 10,
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: AppTheme.electricPurple.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progress,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: AppTheme.sunsetGradient,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Progress Percentage
                Text(
                  '${(progress * 100).toInt()}% ${AppLocalizations.t('percent_complete', lang)}',
                  style: const TextStyle(
                    color: AppTheme.electricPurple,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 28),

                // Question Card
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        // Question Emoji
                        BounceIn(
                          key: ValueKey('emoji_${question.id}'),
                          child: Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              gradient: AppTheme.freshGradient,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: AppTheme.softShadow(AppTheme.skyBlue),
                            ),
                            child: Center(
                              child: Text(
                                question.emoji,
                                style: const TextStyle(fontSize: 48),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Question Text
                        Text(
                          question.textFor(lang),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Option A
                        _buildOptionCard(
                          option: 'A',
                          text: question.optionAFor(lang),
                          isSelected: _selectedOption == 'A',
                          onTap: () => _selectOption('A', provider),
                        ),

                        const SizedBox(height: 18),

                        // Option B
                        _buildOptionCard(
                          option: 'B',
                          text: question.optionBFor(lang),
                          isSelected: _selectedOption == 'B',
                          onTap: () => _selectOption('B', provider),
                        ),

                        const SizedBox(height: 28),

                        // Navigation Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            if (provider.currentQuestionIndex > 0)
                              TextButton.icon(
                                onPressed: () {
                                  provider.previousQuestion();
                                },
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: AppTheme.electricPurple,
                                ),
                                label: Text(
                                  AppLocalizations.t('previous', lang),
                                  style: const TextStyle(
                                    color: AppTheme.electricPurple,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              )
                            else
                              const SizedBox.shrink(),

                            TextButton(
                              onPressed: () {
                                // Skip question by selecting option A as default
                                _selectOption('A', provider);
                              },
                              child: Text(
                                AppLocalizations.t('skip', lang),
                                style: TextStyle(
                                  color: AppTheme.textDark.withValues(
                                    alpha: 0.5,
                                  ),
                                  fontWeight: FontWeight.w600,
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
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: const BannerAdWidget(),
    );
  }

  Widget _buildOptionCard({
    required String option,
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ScaleTransition(
      scale: isSelected ? _scaleAnimation : const AlwaysStoppedAnimation(1.0),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: isSelected ? AppTheme.candyGradient : null,
            color: isSelected ? null : Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: isSelected
                  ? Colors.transparent
                  : AppTheme.electricPurple.withValues(alpha: 0.15),
              width: 2,
            ),
            boxShadow: isSelected
                ? AppTheme.softShadow(AppTheme.electricPurple, alpha: 0.4)
                : AppTheme.softShadow(Colors.grey, alpha: 0.08),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.3)
                      : AppTheme.electricPurple.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    option,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : AppTheme.electricPurple,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.textDark,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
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
