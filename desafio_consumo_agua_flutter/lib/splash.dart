import 'package:flutter/material.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  final ValueChanged<bool> onThemeChanged;
  final bool isDarkMode;

  const SplashScreen({
    super.key,
    required this.onThemeChanged,
    required this.isDarkMode,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late bool _darkMode;

  @override
  void initState() {
    super.initState();
    _darkMode = widget.isDarkMode;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF222222)
          : const Color(0xFFEEEEEE),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF333333) : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isDark
                        ? const Color(0xFF555555)
                        : const Color(0xFFDDDDDD),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ÍCONE CENTRAL ESTILIZADO
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF222222)
                            : const Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isDark
                              ? const Color(0xFF555555)
                              : const Color(0xFFDDDDDD),
                        ),
                      ),
                      child: const Center(
                        child: Text('💧', style: TextStyle(fontSize: 48)),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // TÍTULO DA APLICAÇÃO
                    Text(
                      'Controle de Água',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: isDark ? Colors.white : const Color(0xFF222222),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // SUBTÍTULO DESCRITIVO
                    Text(
                      'Acompanhe e atinja suas metas de hidratação diária de forma simples.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: isDark
                            ? const Color(0xFFBBBBBB)
                            : const Color(0xFF777777),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // CARD SELETOR DE TEMA (INSET BLOCKS)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF222222)
                            : const Color(0xFFEEEEEE),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isDark
                              ? const Color(0xFF555555)
                              : const Color(0xFFDDDDDD),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _darkMode ? Icons.dark_mode : Icons.light_mode,
                            size: 20,
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF222222),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Tema escuro',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF222222),
                              ),
                            ),
                          ),
                          Switch.adaptive(
                            value: _darkMode,
                            onChanged: (value) {
                              setState(() {
                                _darkMode = value;
                              });
                              widget.onThemeChanged(value);
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // BOTÃO PRINCIPAL (ENTRAR)
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HomeScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDark
                              ? Colors.white
                              : const Color(0xFF222222),
                          foregroundColor: isDark
                              ? const Color(0xFF222222)
                              : Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Entrar no app',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward_rounded, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
