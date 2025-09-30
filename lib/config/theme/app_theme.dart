import 'package:flutter/material.dart';

const Color customColor = Color(0xFF6750A4);
const List<Color> colorTheme = [
  customColor,
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
];

class AppTheme {

  final int selectedColor;
  final bool isDarkMode;

  AppTheme({this.isDarkMode = false, this.selectedColor = 0})
    : assert(selectedColor >= 0 && selectedColor <= colorTheme.length - 1, 'Selecciona un valor entre 0 y ${colorTheme.length - 1}');


  ThemeData theme(){
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: colorTheme[selectedColor],
      brightness: isDarkMode ? Brightness.dark : Brightness.light
    );
  }
}