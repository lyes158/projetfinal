import 'package:flutter/material.dart';
import '../services/objets_data.dart';
import 'search_page.dart';
import 'categories_page.dart';
import 'publish_page.dart';
import 'favorites_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String recherche = '';

  @override
  Widget build(BuildContext context) {

    // Filtrer les objets selon la recherche
    var resultats = objets.reversed.where((objet) {
      return objet.nom.toLowerCase().contains(
        recherche.toLowerCase(),
      );
    }).toList();

    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),

      appBar: AppBar(
        title: Text('Retrouve Tout'),
      ),

      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Barre de recherche fonctionnelle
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
              ).then((value) {
                if (mounted) {
                  setState(() {});
                }
              });
            },
            child: Text('Voir les catégories'),
          ),

          SizedBox(height: 20),

          Text(
            recherche.isEmpty
                ? 'Annonces récentes'
                : 'Résultats de recherche',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 10),

          // Message si aucun résultat
          if (resultats.isEmpty)
            Center(
              child: Text('Aucun objet trouvé'),
            ),

          // Affichage des résultats
          for (var objet in resultats)
            Card(
              color: Colors.white,
              child: ListTile(
                leading: Icon(
                  Icons.inventory_2,
                  color: Color(0xFF18796E),
                ),

                title: Text(objet.nom),

                subtitle: Text(
                  objet.statut + ' - ' + objet.lieu,
                ),

                trailing: Icon(Icons.arrow_forward_ios),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          DetailPage(objet: objet),
                    ),
                  ).then((value) {
                    if (mounted) {
                      setState(() {});
                    }
                  });
                },
              ),
            ),
        ],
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
            ).then((value) {
              if (mounted) {
                setState(() {});
              }
            });
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PublishPage(),
              ),
            ).then((value) {
              if (mounted) {
                setState(() {});
              }
            });
          }

          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FavoritesPage(),
              ),
            ).then((value) {
              if (mounted) {
                setState(() {});
              }
            });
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