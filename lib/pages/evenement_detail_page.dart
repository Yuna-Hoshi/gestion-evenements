// evenement_detail_page.dart

import 'package:flutter/material.dart';
import '../models/evenement.dart';
import '../utils/date_utils.dart';

class EvenementDetailPage extends StatelessWidget {
  final Evenement evenement;
  final String baseUrl = "http://127.0.0.1:8000"; // URL de base de votre serveur Django

  const EvenementDetailPage({Key? key, required this.evenement}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Construction de l'URL complète de l'image
    final imageUrl = evenement.image != null && evenement.image!.isNotEmpty
        ? "$baseUrl${evenement.image}"
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(evenement.titre),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image de l'événement
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: imageUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(
                          child: Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                        ),
                      ),
                    )
                  : const Center(
                      child: Icon(Icons.image, size: 80, color: Colors.grey),
                    ),
            ),
            const SizedBox(height: 16),
            
            // Titre de l'événement
            Text(
              evenement.titre,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 8),

            // Date et Lieu
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 18, color: Colors.indigo),
                const SizedBox(width: 8),
                Text(
                  "Date : ${formatEventDate(evenement.date)}",
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 18, color: Colors.indigo),
                const SizedBox(width: 8),
                Text(
                  "Lieu : ${evenement.lieu}",
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Description
            const Text(
              "Description",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              evenement.description,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),

            // Bouton "Ajouter au calendrier"
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Logique pour ajouter au calendrier personnel
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Événement ajouté au calendrier !"))
                  );
                },
                icon: const Icon(Icons.add_circle_outline),
                label: const Text("Ajouter au calendrier", style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}