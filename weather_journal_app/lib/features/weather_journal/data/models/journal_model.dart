class JournalModel {
  final int id;
  final String city;
  final String mood;
  final String note;
  final double temperature;

  JournalModel({
    required this.id,
    required this.city,
    required this.mood,
    required this.note,
    required this.temperature,
  });

  JournalModel copyWith({
    int? id,
    String? city,
    String? mood,
    String? note,
    double? temperature,
  }) {
    return JournalModel(
      id: id ?? this.id,
      city: city ?? this.city,
      mood: mood ?? this.mood,
      note: note ?? this.note,
      temperature: temperature ?? this.temperature,
    );
  }
}