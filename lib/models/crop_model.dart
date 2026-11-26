class Crop {
  final String id;
  final String name;
  final String plantingDate;
  final String humidityNorm;
  final String description;
  bool isFavorite;

  Crop({
    required this.id,
    required this.name,
    required this.plantingDate,
    required this.humidityNorm,
    required this.description,
    this.isFavorite = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'plantingDate': plantingDate,
      'humidityNorm': humidityNorm,
      'description': description,
      'isFavorite': isFavorite,
    };
  }

  factory Crop.fromJson(Map<String, dynamic> json) {
    return Crop(
      id: json['id'] as String,
      name: json['name'] as String,
      plantingDate: json['plantingDate'] as String,
      humidityNorm: json['humidityNorm'] as String,
      description: json['description'] as String,
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }
}