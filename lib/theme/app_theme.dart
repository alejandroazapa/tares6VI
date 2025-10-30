import 'package:flutter/material.dart';

// Definimos una extensión personalizada para agregar colores extras
@immutable
class ExtraColors extends ThemeExtension<ExtraColors> {
  final Color? success;
  final Color? warning;
  final Color? info;

  const ExtraColors({
    required this.success,
    required this.warning,
    required this.info,
  });

  @override
  ExtraColors copyWith({Color? success, Color? warning, Color? info}) {
    return ExtraColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
    );
  }

  @override
  ExtraColors lerp(ThemeExtension<ExtraColors>? other, double t) {
    if (other is! ExtraColors) return this;
    return ExtraColors(
      success: Color.lerp(success, other.success, t),
      warning: Color.lerp(warning, other.warning, t),
      info: Color.lerp(info, other.info, t),
    );
  }
}

class AppTheme {
  // Tema claro
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF032052),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: Colors.white),
      centerTitle: true,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 18, color: Colors.black87),
    ),
    extensions: const [
      ExtraColors(
        success: Colors.green,
        warning: Colors.orange,
        info: Colors.blueAccent,
      ),
    ],
  );

  // Tema oscuro
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.deepOrange,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.deepOrange,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: Colors.white),
      centerTitle: true,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 18, color: Colors.white),
    ),
    extensions: const [
      ExtraColors(
        success: Colors.lightGreen,
        warning: Colors.amber,
        info: Colors.cyanAccent,
      ),
    ],
  );
}
