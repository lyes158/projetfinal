import 'package:flutter/material.dart';
import '../services/objets_data.dart';
import 'detail_page.dart';

class FavoritesPage extends StatefulWidget {
  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {

    // Liste des objets favoris
    var favoris = objets.where((objet) {
      return objet.favori == true;
    }).toList();

    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
      appBar: AppBar(
        title: Text('Mes favoris'),
      ),

      body: favoris.isEmpty
          ? Center(
              child: Text('Aucun objet dans les favoris'),
            )
          : ListView(
              padding: EdgeInsets.all(16),
              children: [
                for (var objet in favoris)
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

                      // Retirer un objet des favoris
                      trailing: IconButton(
                        icon: Icon(
                          Icons.favorite,
                          color: Colors.red,
                        ),
                        onPressed: () {
                          setState(() {
                            objet.favori = false;
                          });
                        },
                      ),

                      // Afficher les détails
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
    );
  }
}