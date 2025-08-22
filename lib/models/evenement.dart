// models/evenement.dart
class Evenement {
  final int id;
  final String titre;
  final String description;
  final String date;
  final String? image;
  final String lieu;

  Evenement({
    required this.id,
    required this.titre,
    required this.description,
    required this.date,
    this.image,
    required this.lieu,
  });

  factory Evenement.fromJson(Map<String, dynamic> json) {
    return Evenement(
      id: json['id'] as int,
      titre: json['titre'] as String,
      description: json['description'] as String,
      date: json['date'] as String,
      image: json['image'] as String?,
      // Correction pour gérer l'objet lieu ou une valeur null
      lieu: json['lieu'] is Map
          ? (json['lieu'] as Map)['nom'] as String? ?? 'N/A'
          : 'N/A',
    );
  }
}