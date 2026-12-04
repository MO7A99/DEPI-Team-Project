import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'services/storage.dart';
import 'cubits/learning_cubit.dart';
import 'screens/onboarding_screen.dart';
import 'screens/main_screen.dart';
import 'screens/splash_screen.dart';

const Color veloraNavy = Color(0xFF14203E);
const Color veloraBlue = Color(0xFF287FC3);
const Color veloraSky = Color(0xFF76C4E8);
const Color veloraCoral = Color(0xFFFF795D);
const Color veloraCanvas = Color(0xFFF5F8FC);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = Storage();
  try {
    await storage.init();
    runApp(
      BlocProvider(
        create: (_) => LearningCubit(storage),
        child: const VeloraApp(),
      ),
    );
  } catch (_) {
    runApp(const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Secure storage could not open. Restart the app or restore your device data. Clearing app data will erase progress.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    ));
  }
}

class VeloraApp extends StatefulWidget {
  const VeloraApp({super.key});

  @override
  State<VeloraApp> createState() => _VeloraAppState();
}

class _VeloraAppState extends State<VeloraApp> {
  bool showSplash = true;

  ThemeData _theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: veloraBlue,
      brightness: brightness,
      primary: veloraBlue,
      secondary: veloraCoral,
      surface: dark ? const Color(0xFF17243B) : Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark ? const Color(0xFF101A2B) : veloraCanvas,
      fontFamily: 'Roboto',
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        backgroundColor: dark ? const Color(0xFF101A2B) : veloraCanvas,
        foregroundColor: dark ? Colors.white : veloraNavy,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: dark ? Colors.white : veloraNavy,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
      textTheme: ThemeData(
        brightness: brightness,
        useMaterial3: true,
      ).textTheme.copyWith(
        headlineLarge: TextStyle(
          fontSize: 30,
          height: 1.12,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.8,
          color: dark ? Colors.white : veloraNavy,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          height: 1.18,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
          color: dark ? Colors.white : veloraNavy,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: dark ? Colors.white : veloraNavy,
        ),
        bodyLarge: TextStyle(
          fontSize: 14,
          height: 1.45,
          color: dark ? const Color(0xFFCBD5E1) : const Color(0xFF66758B),
        ),
        bodyMedium: TextStyle(
          fontSize: 13,
          height: 1.4,
          color: dark ? const Color(0xFFCBD5E1) : const Color(0xFF718096),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: dark ? const Color(0xFF1C2B43) : const Color(0xFFF1F5FA),
        hintStyle: TextStyle(color: dark ? Colors.white54 : const Color(0xFF9AA8B9)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: veloraBlue, width: 1.4),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: veloraBlue,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        side: BorderSide(color: scheme.outlineVariant),
        labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: dark ? const Color(0xFF17243B) : Colors.white,
        indicatorColor: veloraBlue.withOpacity(0.12),
        labelTextStyle: MaterialStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 11,
            fontWeight: states.contains(MaterialState.selected)
                ? FontWeight.w800
                : FontWeight.w500,
          ),
        ),
        elevation: 8,
      ),
      dividerColor: dark ? const Color(0xFF2A3A53) : const Color(0xFFEBF0F5),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LearningCubit, LearningState>(
      builder: (context, state) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Velora',
        theme: _theme(Brightness.light),
        darkTheme: _theme(Brightness.dark),
        themeMode: state.dark ? ThemeMode.dark : ThemeMode.light,
        home: showSplash
            ? SplashScreen(onFinished: () => setState(() => showSplash = false))
            : (state.name.isEmpty ? const Onboarding() : const MainScreen()),
      ),
    );
  }
}
