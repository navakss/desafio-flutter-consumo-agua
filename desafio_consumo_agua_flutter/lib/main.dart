import 'package:flutter/material.dart';
import 'splash.dart';

void main() {
  runApp(const MeuAppAgua());
}

class MeuAppAgua extends StatefulWidget {
  const MeuAppAgua({super.key});

  @override
  State<MeuAppAgua> createState() => _MeuAppAguaState();
}

class _MeuAppAguaState extends State<MeuAppAgua> {
  final ValueNotifier<ThemeMode> _themeNotifier =
      ValueNotifier(ThemeMode.light);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeNotifier,
      builder: (_, currentMode, __) {
        return MaterialApp(
          title: 'Controle de Água',
          debugShowCheckedModeBanner: false,

          theme: ThemeData(
            brightness: Brightness.light,
            useMaterial3: true,
            fontFamily: 'Arial',
            scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          ),

          darkTheme: ThemeData(
            brightness: Brightness.dark,
            useMaterial3: true,
            fontFamily: 'Arial',
            scaffoldBackgroundColor: const Color(0xFF222222),
          ),

          themeMode: currentMode,

          home: SplashScreen(
            isDarkMode: currentMode == ThemeMode.dark,
            onThemeChanged: (bool isDark) {
              _themeNotifier.value =
                  isDark ? ThemeMode.dark : ThemeMode.light;
            },
          ),
        );
      },
    );
  }
}