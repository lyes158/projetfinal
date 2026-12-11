import 'package:flutter/material.dart';

class PublishPage extends StatefulWidget {
  @override
  State<PublishPage> createState() => _PublishPageState();
}

class _PublishPageState extends State<PublishPage> {
  String categorie = 'Électronique';
  String statut = 'Perdu';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
      appBar: AppBar(
        title: Text('Publier une annonce'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: 'Nom de l’objet',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 15),

          TextField(
            decoration: InputDecoration(
              labelText: 'Description',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),

          SizedBox(height: 15),

          // Choix de la catégorie
          DropdownButtonFormField<String>(
            value: categorie,
            decoration: InputDecoration(
              labelText: 'Catégorie',
              border: OutlineInputBorder(),
            ),
            items: [
              DropdownMenuItem(
                value: 'Électronique',
                child: Text('Électronique'),
              ),
              DropdownMenuItem(
                value: 'Clés',
                child: Text('Clés'),
              ),
              DropdownMenuItem(
                value: 'Sacs',
                child: Text('Sacs'),
              ),
              DropdownMenuItem(
                value: 'Documents',
                child: Text('Documents'),
              ),
              DropdownMenuItem(
                value: 'Autres',
                child: Text('Autres'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                categorie = value!;
              });
            },
          ),

          SizedBox(height: 15),

          // Choix du statut
          DropdownButtonFormField<String>(
            value: statut,
            decoration: InputDecoration(
              labelText: 'Statut',
              border: OutlineInputBorder(),
            ),
            items: [
              DropdownMenuItem(
                value: 'Perdu',
                child: Text('Perdu'),
              ),
              DropdownMenuItem(
                value: 'Retrouvé',
                child: Text('Retrouvé'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                statut = value!;
              });
            },
          ),

          SizedBox(height: 15),

          TextField(
            decoration: InputDecoration(
              labelText: 'Lieu',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 15),

          TextField(
            decoration: InputDecoration(
              labelText: 'Date',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF18796E),
              foregroundColor: Colors.white,
            ),
            onPressed: () {},
            child: Text('Publier'),
          ),
        ],
      ),
    );
  }
}