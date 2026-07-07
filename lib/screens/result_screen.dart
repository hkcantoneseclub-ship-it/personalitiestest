import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/personality_type.dart';
import '../data/personality_data.dart';
import '../providers/test_provider.dart';
import '../widgets/radar_chart_widget.dart';
import '../localization/app_localizations.dart';
import '../theme/app_theme.dart';
import 'welcome_screen.dart';

class ResultScreen extends StatelessWidget {
  final TestResult result;

  const ResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final personality = PersonalityData.getType(result.personalityCode)!;
    final lang = context.lang;

    return Scaffold(
      backgroundColor: AppTheme.bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Hero Header
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: personality.gradientColors,
                  ),
                ),
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    BounceIn(
                      child: Text(
                        AppLocalizations.t('test_complete', lang),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Personality Illustration / Icon
                    BounceIn(
                      delay: const Duration(milliseconds: 100),
                      child: Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(32),
                        ),
                        child: personality.imageAsset.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(32),
                                child: Image.asset(
                                  personality.imageAsset,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stack) =>
                                      Center(
                                        child: Text(
                                          personality.emoji,
                                          style: const TextStyle(fontSize: 72),
                                        ),
                                      ),
                                ),
                              )
                            : Center(
                                child: Text(
                                  personality.emoji,
                                  style: const TextStyle(fontSize: 72),
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Personality Code
                    Text(
                      personality.code,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Personality Name
                    Text(
                      personality.nameFor(lang),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Tagline
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '"${personality.taglineFor(lang)}"',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Global Percentage
                    Text(
                      AppLocalizations.shareWithWorld(
                        lang,
                        personality.globalPercentage,
                      ),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Dimensions Radar Chart
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.t('core_dimensions', lang),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 250,
                          child: RadarChartWidget(
                            dimensions: result.dimensions,
                            lang: lang,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildDimensionBars(result.dimensions, lang),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Traits Tags
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.t('key_traits', lang),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: personality.traitsFor(lang).map((trait) {
                            return Chip(
                              label: Text(trait),
                              backgroundColor: personality.gradientColors[0]
                                  .withValues(alpha: 0.1),
                              labelStyle: TextStyle(
                                color: personality.gradientColors[0],
                                fontWeight: FontWeight.w600,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Strengths and Challenges
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    '✅',
                                    style: TextStyle(fontSize: 24),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    AppLocalizations.t('strengths', lang),
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              ...personality.strengthsFor(lang).map((strength) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        '• ',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: AppTheme.limeGreen,
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          strength,
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    '⚠️',
                                    style: TextStyle(fontSize: 24),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    AppLocalizations.t('challenges', lang),
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              ...personality.challengesFor(lang).map((
                                challenge,
                              ) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        '• ',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: AppTheme.sunOrange,
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          challenge,
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Career Recommendations
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.t('career_recommendations', lang),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...personality.careersFor(lang).map((career) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: personality.gradientColors[0].withValues(
                                alpha: 0.05,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: personality.gradientColors[0].withValues(
                                  alpha: 0.2,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.work_outline,
                                  color: personality.gradientColors[0],
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    career,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Compatibility
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.t('relationships', lang),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),

                        Text(
                          AppLocalizations.t('best_matches', lang),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.limeGreen,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: personality.compatibleTypes.map((type) {
                            final compatType = PersonalityData.getType(type);
                            return Chip(
                              avatar: Text(compatType?.emoji ?? ''),
                              label: Text(type),
                              backgroundColor: AppTheme.limeGreen.withValues(
                                alpha: 0.12,
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 16),

                        Text(
                          AppLocalizations.t('needs_work', lang),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.sunOrange,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: personality.needsWorkTypes.map((type) {
                            final needsType = PersonalityData.getType(type);
                            return Chip(
                              avatar: Text(needsType?.emoji ?? ''),
                              label: Text(type),
                              backgroundColor: AppTheme.sunOrange.withValues(
                                alpha: 0.12,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.t('about_your_type', lang),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          personality.descriptionFor(lang),
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.6,
                            color: Color(0xFF4B5563),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Action Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Provider.of<TestProvider>(
                            context,
                            listen: false,
                          ).resetTest();
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const WelcomeScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: personality.gradientColors[0],
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.refresh, color: Colors.white),
                        label: Text(
                          AppLocalizations.t('take_test_again', lang),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: personality.gradientColors[0],
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: Icon(
                          Icons.home,
                          color: personality.gradientColors[0],
                        ),
                        label: Text(
                          AppLocalizations.t('back_to_home', lang),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: personality.gradientColors[0],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDimensionBars(Map<String, double> dimensions, String lang) {
    return Column(
      children: dimensions.entries.map((entry) {
        final percentage = entry.value;
        final isFirstDimension = percentage >= 50;
        final displayPercentage = isFirstDimension
            ? percentage
            : (100 - percentage);

        String dimensionLabel;
        String fullDimensionName;
        Color barColor;

        switch (entry.key) {
          case 'E/I':
            dimensionLabel = isFirstDimension
                ? AppLocalizations.t('dim_e', lang)
                : AppLocalizations.t('dim_i', lang);
            fullDimensionName = isFirstDimension ? 'E' : 'I';
            barColor = AppTheme.electricPurple;
            break;
          case 'S/N':
            dimensionLabel = isFirstDimension
                ? AppLocalizations.t('dim_s', lang)
                : AppLocalizations.t('dim_n', lang);
            fullDimensionName = isFirstDimension ? 'S' : 'N';
            barColor = AppTheme.skyBlue;
            break;
          case 'T/F':
            dimensionLabel = isFirstDimension
                ? AppLocalizations.t('dim_t', lang)
                : AppLocalizations.t('dim_f', lang);
            fullDimensionName = isFirstDimension ? 'T' : 'F';
            barColor = AppTheme.sunOrange;
            break;
          case 'J/P':
            dimensionLabel = isFirstDimension
                ? AppLocalizations.t('dim_j', lang)
                : AppLocalizations.t('dim_p', lang);
            fullDimensionName = isFirstDimension ? 'J' : 'P';
            barColor = AppTheme.limeGreen;
            break;
          default:
            dimensionLabel = '';
            fullDimensionName = '';
            barColor = Colors.grey;
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$fullDimensionName - $dimensionLabel',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${displayPercentage.toInt()}%',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: barColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: displayPercentage / 100,
                  minHeight: 12,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(barColor),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
