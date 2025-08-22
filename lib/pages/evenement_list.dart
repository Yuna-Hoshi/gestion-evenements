// lib/pages/evenement_list_page.dart

import 'package:flutter/material.dart';
import '../models/evenement.dart';
import '../services/api_service.dart';
import 'evenement_detail_page.dart'; // 👈 On importe la page des détails ici !

class EvenementListPage extends StatefulWidget {
  const EvenementListPage({Key? key}) : super(key: key);

  @override
  State<EvenementListPage> createState() => _EvenementListPageState();
}

class _EvenementListPageState extends State<EvenementListPage> {
  late Future<List<Evenement>> futureEvenements;
  String searchQuery = "";
  
  // 💡 Correction 1 : On crée une instance de la classe ApiService.
  final ApiService _apiService = ApiService(); 

  @override
  void initState() {
    super.initState();
    // On utilise l'instance `_apiService` pour appeler la méthode.
    futureEvenements = ApiService.getEvenements();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Liste des événements",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Rechercher un événement...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
              onChanged: (value) => setState(() {
                searchQuery = value.toLowerCase();
              }),
            ),
          ),

          // Liste des événements
          Expanded(
            child: FutureBuilder<List<Evenement>>(
              future: futureEvenements,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Erreur : ${snapshot.error}"));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("Aucun événement disponible"));
                }

                final filtered = snapshot.data!
                    .where((e) => e.titre.toLowerCase().contains(searchQuery))
                    .toList();

                if (filtered.isEmpty) {
                  return const Center(child: Text("Aucun résultat pour cette recherche"));
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final evenement = filtered[index];
                    return InkWell( // 💡 Correction 2 : On enveloppe la Card dans un InkWell.
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EvenementDetailPage(evenement: evenement),
                          ),
                        );
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                              child: Image.network(
                                "https://picsum.photos/seed/${evenement.id}/800/300",
                                fit: BoxFit.cover,
                                height: 150,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 150,
                                    color: Colors.grey.shade300,
                                    child: const Center(child: Icon(Icons.image_not_supported, size: 50, color: Colors.grey)),
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    evenement.titre,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.indigo,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    evenement.description,
                                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      const Icon(Icons.calendar_today, size: 16, color: Colors.teal),
                                      const SizedBox(width: 5),
                                      Text(
                                        evenement.date,
                                        style: const TextStyle(fontSize: 14, color: Colors.black54),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on, size: 16, color: Colors.redAccent),
                                      const SizedBox(width: 5),
                                      Text(
                                        evenement.lieu,
                                        style: const TextStyle(fontSize: 14, color: Colors.black54),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}