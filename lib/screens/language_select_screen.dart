import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../localization/app_localizations.dart';
import '../providers/locale_provider.dart';
import '../theme/app_theme.dart';
import 'welcome_screen.dart';

/// Language selection screen shown once on first launch (or whenever
/// the user taps "Language" from the welcome screen). Playful, card-based
/// UI matching the app's vibrant Gen-Z visual style.
class LanguageSelectScreen extends StatefulWidget {
  final bool isInitialSetup;
  const LanguageSelectScreen({super.key, this.isInitialSetup = true});

  @override
  State<LanguageSelectScreen> createState() => _LanguageSelectScreenState();
}

class _LanguageSelectScreenState extends State<LanguageSelectScreen> {
  String? _selectedCode;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<LocaleProvider>(context, listen: false);
    _selectedCode = provider.languageCode;
  }

  @override
  Widget build(BuildContext context) {
    final lang = _selectedCode ?? 'zh_TW';

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.heroGradient),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 24),
              BounceIn(
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text('🌎', style: TextStyle(fontSize: 52)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppLocalizations.t('language_select_title', lang),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  AppLocalizations.t('language_select_subtitle', lang),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppTheme.bgLight,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(36),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.separated(
                          itemCount: kSupportedLanguages.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final option = kSupportedLanguages[index];
                            final isSelected = option.code == _selectedCode;
                            return BounceIn(
                              delay: Duration(milliseconds: 60 * index),
                              child: _buildLanguageCard(option, isSelected),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 58,
                        child: ElevatedButton(
                          onPressed: () async {
                            final provider = Provider.of<LocaleProvider>(
                              context,
                              listen: false,
                            );
                            await provider.setLanguage(
                              _selectedCode ?? 'zh_TW',
                            );
                            if (!context.mounted) return;
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const WelcomeScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.hotPink,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(
                            AppLocalizations.t('continue_button', lang),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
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

  Widget _buildLanguageCard(LanguageOption option, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCode = option.code;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          gradient: isSelected ? AppTheme.candyGradient : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : AppTheme.electricPurple.withValues(alpha: 0.15),
            width: 2,
          ),
          boxShadow: isSelected
              ? AppTheme.softShadow(AppTheme.electricPurple, alpha: 0.35)
              : AppTheme.softShadow(Colors.grey, alpha: 0.08),
        ),
        child: Row(
          children: [
            Text(option.flag, style: const TextStyle(fontSize: 30)),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                option.nativeName,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppTheme.textDark,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.white, size: 26)
            else
              Icon(
                Icons.circle_outlined,
                color: AppTheme.electricPurple.withValues(alpha: 0.3),
                size: 26,
              ),
          ],
        ),
      ),
    );
  }
}
