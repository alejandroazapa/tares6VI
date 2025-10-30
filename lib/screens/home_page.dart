import 'package:flutter/material.dart';
import '../main.dart';
import 'config_page.dart';
import '../theme/app_theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MyThemeController.of(context);
    final bool isDark = controller?.isDarkMode ?? false;

    final colors = Theme.of(context).extension<ExtraColors>()!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Themes'),
        actions: [
          Switch(
            value: isDark,
            onChanged: (value) => controller?.toggleTheme(value),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isDark ? '🌙 Modo Oscuro Activado' : '☀️ Modo Claro Activado',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 30),
              Text(
                'Colores extendidos:',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ColorBox(color: colors.success!, label: 'Éxito'),
                  ColorBox(color: colors.warning!, label: 'Alerta'),
                  ColorBox(color: colors.info!, label: 'Info'),
                ],
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.settings),
                label: const Text('Ir a Configuración'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ConfigPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ColorBox extends StatelessWidget {
  final Color color;
  final String label;

  const ColorBox({super.key, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(width: 40, height: 40, color: color),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
