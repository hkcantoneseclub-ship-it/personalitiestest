import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/test_provider.dart';
import 'providers/locale_provider.dart';
import 'screens/welcome_screen.dart';
import 'screens/language_select_screen.dart';
import 'services/ad_service.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize AdMob SDK as early as possible so ads can preload.
  AdService.instance.initialize();
  runApp(const PersonaQuestApp());
}

class PersonaQuestApp extends StatelessWidget {
  const PersonaQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TestProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ],
      child: MaterialApp(
        title: 'Personalities Test: 16型人格測試',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.themeData,
        home: const AppLaunchGate(),
      ),
    );
  }
}

/// Shows the App Open (splash) ad on launch, then transitions to the
/// language-selection screen (first launch only) or the welcome screen.
class AppLaunchGate extends StatefulWidget {
  const AppLaunchGate({super.key});

  @override
  State<AppLaunchGate> createState() => _AppLaunchGateState();
}

class _AppLaunchGateState extends State<AppLaunchGate> {
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    // Give the App Open Ad a brief moment to finish loading, then show it.
    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      AdService.instance.showAppOpenAdIfAvailable(
        onComplete: () {
          if (!mounted) return;
          setState(() {
            _ready = true;
          });
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) {
      return Container(
        decoration: const BoxDecoration(gradient: AppTheme.heroGradient),
        child: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }
    return Consumer<LocaleProvider>(
      builder: (context, locale, child) {
        if (!locale.isLoaded) {
          return Container(
            decoration: const BoxDecoration(gradient: AppTheme.heroGradient),
            child: const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          );
        }
        if (!locale.hasSelectedLanguage) {
          return const LanguageSelectScreen(isInitialSetup: true);
        }
        return const WelcomeScreen();
      },
    );
  }
}
