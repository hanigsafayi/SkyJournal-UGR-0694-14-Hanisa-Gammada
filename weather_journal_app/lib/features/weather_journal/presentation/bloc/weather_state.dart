part of 'weather_bloc.dart';

abstract class WeatherState {}

class WeatherInitial extends WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherLoaded extends WeatherState {
  final List<JournalModel> journals;
  final WeatherModel? weather;

  WeatherLoaded(this.journals, this.weather);
}

class WeatherError extends WeatherState {
  final String message;

  WeatherError(this.message);
}