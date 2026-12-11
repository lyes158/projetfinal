import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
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
              decoration: InputDecoration(
                hintText: 'Rechercher un objet...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: Icon(Icons.phone_android),
                title: Text('Téléphone Samsung'),
                subtitle: Text('Perdu - Collège Boréal'),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.vpn_key),
                title: Text('Clés'),
                subtitle: Text('Retrouvé - Bibliothèque'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}