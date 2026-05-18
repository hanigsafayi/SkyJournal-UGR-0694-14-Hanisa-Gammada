import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../models/weather_model.dart';

class WeatherService {
  final Dio dio = Dio();

  Future<WeatherModel> fetchWeather(String city) async {
    final response = await dio.get(
      ApiConstants.baseUrl,
      queryParameters: {
        'q': city,
        'appid': ApiConstants.apiKey,
        'units': 'metric',
      },
    );

    return WeatherModel.fromJson(response.data);
  }
}