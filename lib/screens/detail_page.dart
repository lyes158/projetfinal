import 'package:flutter/material.dart';
import '../models/objet.dart';

class DetailPage extends StatelessWidget {
  final Objet objet;

  DetailPage({required this.objet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
      appBar: AppBar(
        title: Text('Détails de l’objet'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(
                Icons.inventory_2,
                size: 100,
                color: Color(0xFF18796E),
              ),
            ),

            SizedBox(height: 20),

            Text(
              objet.nom,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text('Statut : ${objet.statut}'),
            SizedBox(height: 10),

            Text('Catégorie : ${objet.categorie}'),
            SizedBox(height: 10),

            Text('Lieu : ${objet.lieu}'),
            SizedBox(height: 10),

            Text('Date : ${objet.date}'),
            SizedBox(height: 20),

            Text(
              'Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Text(objet.description),
          ],
        ),
      ),
    );
  }
}