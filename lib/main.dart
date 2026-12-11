import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: Text('Retrouve Tout'),
        backgroundColor: Color(0xFF18796E),
      ),
      body: Center(
        child: Text('Bienvenue sur Retrouve Tout'),
      ),
    ),
  ));
}