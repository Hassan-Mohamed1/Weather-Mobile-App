import 'package:dio/dio.dart';
import 'package:weather_app/Models/WeatherModel.dart';

class WeatherService{
  static Dio dio = Dio();
  static getWeather(String City)async
  {
    Response response = await dio.get('https://api.weatherapi.com/v1/current.json?q=$City&key=805d8e4621234f858ee72953251903');
    if(response.statusCode == 200)
    {
      return WeatherModel.FromJson(response.data);
    }
    else
    {
      throw Exception("Error");
    }
  }
}