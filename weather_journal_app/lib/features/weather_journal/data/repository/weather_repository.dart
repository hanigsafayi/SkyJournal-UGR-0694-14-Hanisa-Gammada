import '../models/journal_model.dart';
import '../services/weather_service.dart';

class WeatherRepository {
  final WeatherService service;

  WeatherRepository(this.service);

  final List<JournalModel> journals = [];

  Future<double> getTemperature(String city) async {
    final weather = await service.fetchWeather(city);
    return weather.temperature;
  }
}