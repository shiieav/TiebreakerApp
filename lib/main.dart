import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/decision_service.dart';
import 'screens/home_screen.dart';

void main() => runApp(const TiebreakerApp());

class TiebreakerApp extends StatelessWidget {
  const TiebreakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DecisionService()),
      ],
      child: MaterialApp(
        title: 'Tiebreaker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF1A1A1A),
            onPrimary: Color(0xFFFFFFFF),
            secondary: Color(0xFFF5C842),
            onSecondary: Color(0xFF1A1A1A),
            surface: Color(0xFFFFFFFF),
            onSurface: Color(0xFF1A1A1A),
            background: Color(0xFFF7F6F3),
            onBackground: Color(0xFF1A1A1A),
            outline: Color(0xFFE0DDD6),
            surfaceVariant: Color(0xFFF0EEE9),
          ),
          scaffoldBackgroundColor: const Color(0xFFF7F6F3),
          fontFamily: 'Georgia',
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFFFFFFF),
            foregroundColor: Color(0xFF1A1A1A),
            elevation: 0,
            centerTitle: true,
            surfaceTintColor: Colors.transparent,
            titleTextStyle: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
              letterSpacing: -0.2,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A1A1A),
              foregroundColor: const Color(0xFFFFFFFF),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
              textStyle: const TextStyle(
                fontFamily: 'Georgia',
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.1,
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFFFFFFFF),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0DDD6), width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE0DDD6), width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
              const BorderSide(color: Color(0xFF1A1A1A), width: 1.5),
            ),
            labelStyle:
            const TextStyle(color: Color(0xFF888580), fontSize: 14),
            hintStyle:
            const TextStyle(color: Color(0xFFB0ADA6), fontSize: 14),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          tabBarTheme: const TabBarThemeData(
            labelColor: Color(0xFF1A1A1A),
            unselectedLabelColor: Color(0xFF888580),
            indicatorColor: Color(0xFFF5C842),
            indicatorSize: TabBarIndicatorSize.label,
            labelStyle: TextStyle(
              fontFamily: 'Georgia',
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            unselectedLabelStyle: TextStyle(
              fontFamily: 'Georgia',
              fontWeight: FontWeight.w400,
              fontSize: 13,
            ),
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}