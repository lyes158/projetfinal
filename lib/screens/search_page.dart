import 'package:flutter/material.dart';
import '../services/objets_data.dart';
import 'detail_page.dart';
class SearchPage extends StatefulWidget {
  final String categorie;

  SearchPage({this.categorie = ''});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String recherche = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
      appBar: AppBar(
        title: Text('Recherche'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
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

          for (var objet in objets)
            if (objet.nom.toLowerCase().contains(
                    recherche.toLowerCase()) &&
                (widget.categorie == '' ||
                    objet.categorie == widget.categorie))
              Card(
                child: ListTile(
                  title: Text(objet.nom),
  subtitle: Text(objet.statut + ' - ' + objet.lieu),
  trailing: Icon(Icons.arrow_forward_ios),

  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(objet: objet),
      ),
    );
  },),
              ),
        ],
      ),
    );
  }
}