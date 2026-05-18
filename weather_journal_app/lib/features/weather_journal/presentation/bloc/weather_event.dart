part of 'weather_bloc.dart';

abstract class WeatherEvent {}

class FetchWeatherEvent extends WeatherEvent {
  final String city;

  FetchWeatherEvent(this.city);
}

class AddJournalEvent extends WeatherEvent {
  final String city;
  final String mood;
  final String note;

  AddJournalEvent({
    required this.city,
    required this.mood,
    required this.note,
  });
}

class DeleteJournalEvent extends WeatherEvent {
  final int id;

  DeleteJournalEvent(this.id);
}

class UpdateJournalEvent extends WeatherEvent {
  final int id;
  final String city;
  final String mood;
  final String note;

  UpdateJournalEvent({
    required this.id,
    required this.city,
    required this.mood,
    required this.note,
  });
}