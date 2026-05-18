import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/journal_model.dart';
import '../../data/models/weather_model.dart';
import '../../data/repository/weather_repository.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepository repository;

  List<JournalModel> journals = [];

  WeatherModel? currentWeather;

  WeatherBloc(this.repository) : super(WeatherInitial()) {

    // FETCH WEATHER
    on<FetchWeatherEvent>((event, emit) async {

      emit(WeatherLoading());

      try {

        final weather =
            await repository.service.fetchWeather(
          event.city,
        );

        currentWeather = weather;

        emit(
          WeatherLoaded(
            List.from(journals),
            currentWeather,
          ),
        );

      } catch (e) {

        emit(
          WeatherError(
            "Failed to fetch weather",
          ),
        );
      }
    });

    // ADD JOURNAL
    on<AddJournalEvent>((event, emit) async {

      emit(WeatherLoading());

      try {

        final temp =
            await repository.getTemperature(
          event.city,
        );

        journals.add(
          JournalModel(
            id: DateTime.now()
                .millisecondsSinceEpoch,
            city: event.city,
            mood: event.mood,
            note: event.note,
            temperature: temp,
          ),
        );

        final weather =
            await repository.service.fetchWeather(
          event.city,
        );

        currentWeather = weather;

        emit(
          WeatherLoaded(
            List.from(journals),
            currentWeather,
          ),
        );

      } catch (e) {

        emit(
          WeatherError(
            "Failed to add journal",
          ),
        );
      }
    });

    // DELETE
    on<DeleteJournalEvent>((event, emit) {

      journals.removeWhere(
        (j) => j.id == event.id,
      );

      emit(
        WeatherLoaded(
          List.from(journals),
          currentWeather,
        ),
      );
    });

    // UPDATE
    on<UpdateJournalEvent>((event, emit) async {

      emit(WeatherLoading());

      try {

        final temp =
            await repository.getTemperature(
          event.city,
        );

        final index =
            journals.indexWhere(
          (j) => j.id == event.id,
        );

        journals[index] =
            journals[index].copyWith(
          city: event.city,
          mood: event.mood,
          note: event.note,
          temperature: temp,
        );

        final weather =
            await repository.service.fetchWeather(
          event.city,
        );

        currentWeather = weather;

        emit(
          WeatherLoaded(
            List.from(journals),
            currentWeather,
          ),
        );

      } catch (e) {

        emit(
          WeatherError(
            "Update failed",
          ),
        );
      }
    });
  }
}