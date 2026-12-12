import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Retrouve Tout',

      theme: ThemeData(
        // Couleur principale
        primaryColor: Color(0xFF18796E),

        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF18796E),
        ),

        // Couleur de fond
        scaffoldBackgroundColor: Color(0xFFF7F9F8),

        // Style des barres de titre
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF18796E),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),

        // Style des boutons
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF18796E),
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        // Style des champs de saisie
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: Color(0xFF18796E),
              width: 2,
            ),
          ),
        ),
      ),

      home: HomePage(),
    ),
  );
}