import 'package:flutter/material.dart';
import 'search_page.dart';
import 'categories_page.dart';
import 'publish_page.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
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
      appBar: AppBar(
        title: Text('Retrouve Tout'),
        backgroundColor: Color(0xFFF7F9F8),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un objet...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFF18796E),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Vous avez perdu un objet ?',
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 20),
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

SizedBox(height: 10),
            Text(
            
              'Annonces récentes',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
    SizedBox(height: 10),

Card(
  color: Colors.white,
  child: ListTile(
    leading: Icon(Icons.phone_android, size: 35),
    title: Text('Téléphone Samsung'),
    subtitle: Text('Perdu - Collège Boréal'),
    trailing: Icon(Icons.arrow_forward_ios),
  ),
),

Card(
  color: Colors.white,
  child: ListTile(
    leading: Icon(Icons.vpn_key, size: 35),
    title: Text('Clés'),
    subtitle: Text('Retrouvé - Bibliothèque'),
    trailing: Icon(Icons.arrow_forward_ios),
  ),
),        
          ],
        ),
      ),
    );
  }
}