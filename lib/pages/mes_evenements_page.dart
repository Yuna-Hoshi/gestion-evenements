// pages/mes_evenements_page.dart

import 'package:flutter/material.dart';
import '../models/evenement.dart';
import '../services/api_service.dart';
import '../utils/date_utils.dart'; // Importation de l'utilitaire de date
import 'evenement_detail_page.dart';

class MesEvenementsPage extends StatefulWidget {
  const MesEvenementsPage({Key? key}) : super(key: key);

  @override
  State<MesEvenementsPage> createState() => _MesEvenementsPageState();
}

class _MesEvenementsPageState extends State<MesEvenementsPage> {
  late Future<List<Evenement>> futureMesEvenements;

  @override
  void initState() {
    super.initState();
    // TODO: Utiliser un endpoint d'API pour récupérer les événements de l'utilisateur
    futureMesEvenements = ApiService.getEvenements();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Événements"),
        backgroundColor: Colors.indigo,
      ),
      body: FutureBuilder<List<Evenement>>(
        future: futureMesEvenements,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Erreur : ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Aucun événement trouvé"));
          }

          final evenements = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12.0),
            itemCount: evenements.length,
            itemBuilder: (context, index) {
              final e = evenements[index];
              final imageUrl = e.image != null && e.image!.isNotEmpty
                  ? "http://127.0.0.1:8000${e.image}"
                  : null;

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EvenementDetailPage(evenement: e),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image de l'événement
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: imageUrl != null
                            ? Image.network(
                                imageUrl,
                                width: double.infinity,
                                height: 180,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  height: 180,
                                  color: Colors.grey.shade300,
                                  alignment: Alignment.center,
                                  child: const Icon(Icons.image, size: 40),
                                ),
                              )
                            : Container(
                                height: 180,
                                color: Colors.grey.shade300,
                                alignment: Alignment.center,
                                child: const Icon(Icons.image, size: 40),
                              ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              e.titre,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text("📅 ${formatEventDate(e.date)}", style: const TextStyle(fontSize: 14)),
                            Text("📍 ${e.lieu}", style: const TextStyle(fontSize: 14)),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                OutlinedButton.icon(
                                  onPressed: () {
                                    // TODO: Logique pour annuler l'inscription à l'événement
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text("Vous avez annulé votre inscription à ${e.titre}"))
                                    );
                                  },
                                  icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                                  label: const Text("Annuler l'inscription"),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.red,
                                    side: const BorderSide(color: Colors.red),
                                  ),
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
    );
  }
}