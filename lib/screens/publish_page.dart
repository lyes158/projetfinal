import 'package:flutter/material.dart';

class PublishPage extends StatelessWidget {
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