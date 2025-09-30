import 'package:flutter/material.dart';
import 'package:widget_app/config/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  bool isDarkMode = false;
  int selectedColor = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme(
        isDarkMode: isDarkMode,
        selectedColor: selectedColor,
      ).theme(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Widget App'),
          actions: [

            // Dropdown
            DropdownButton<int>(
              value: selectedColor,
              items: List.generate(colorTheme.length, (index) {
                return DropdownMenuItem(
                  value: index,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: colorTheme[index],
                      border: Border.all(color: Colors.black54),
                    ),
                  ),
                );
              }
              ),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedColor = value;
                  });
                }
              },
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  isDarkMode = !isDarkMode;
                });
              },
              icon: Icon(
                isDarkMode ? Icons.dark_mode : Icons.light_mode,
              ),
            ),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Hello World!'),
              FilledButton(
                onPressed: () {},
                child: const Text('Click Me'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
