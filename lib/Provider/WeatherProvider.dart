import 'package:flutter/material.dart';
import 'package:weather_app/Models/WeatherModel.dart';
import 'package:weather_app/Service/WeatherService.dart';

class WeatherProvider extends ChangeNotifier
{
  WeatherModel?weatherModel;
  Future<void> GetWeather(String City)async
  {
    weatherModel = await WeatherService.getWeather(City);
    notifyListeners();
  }
}