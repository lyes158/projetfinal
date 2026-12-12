import 'package:flutter/material.dart';
import 'search_page.dart';
import 'categories_page.dart';
import 'publish_page.dart';
import 'favorites_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),

      appBar: AppBar(
        title: Text('Retrouve Tout'),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barre de recherche
            TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un objet...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // Bannière
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFF18796E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Vous avez perdu un objet ?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 20),

            // Bouton catégories
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CategoriesPage(),
                  ),
                );
              },
              child: Text('Voir les catégories'),
            ),

            SizedBox(height: 20),

            Text(
              'Annonces récentes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.phone_android,
                  color: Color(0xFF18796E),
                ),
                title: Text('Téléphone Samsung'),
                subtitle: Text('Perdu - Collège Boréal'),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.key,
                  color: Color(0xFF18796E),
                ),
                title: Text('Clés'),
                subtitle: Text('Retrouvé - Bibliothèque'),
              ),
            ),
          ],
        ),
      ),

      // Menu de navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF18796E),
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SearchPage(),
              ),
            );
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PublishPage(),
              ),
            );
          }

          // Navigation vers les favoris
          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FavoritesPage(),
              ),
            );
          }
        },

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Publier',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
        ],
      ),
    );
  }
}