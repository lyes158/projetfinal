import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<String> objets = [
    'Téléphone Samsung',
    'Clés',
    'Sac à dos',
    'Portefeuille',
  ];

  String recherche = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
      appBar: AppBar(
        title: Text('Recherche'),
        backgroundColor: Color(0xFFF7F9F8),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                setState(() {
                  recherche = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Rechercher un objet...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            for (String objet in objets)
              if (objet.toLowerCase().contains(
                  recherche.toLowerCase()))
                Card(
                  child: ListTile(
                    leading: Icon(Icons.inventory_2),
                    title: Text(objet),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}