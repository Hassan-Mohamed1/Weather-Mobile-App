import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/Provider/WeatherProvider.dart';
import 'package:weather_app/Widget/WeatherWidget.dart';

class WeatherPage extends StatelessWidget {
  String cityName;
  WeatherPage({super.key , required this.cityName});

  @override
  Widget build(BuildContext context) {
    Provider.of<WeatherProvider>(context,listen: false).GetWeather(cityName);
    return Scaffold(
      appBar: AppBar(
        title: Text("Weather Page"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Consumer<WeatherProvider>(
          builder: (context, value, child) {
            var weatherData = value.weatherModel;
            if(weatherData == null)
            {
              value.GetWeather(cityName);
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            else
            {
              return WeatherWidget(icon: weatherData.icon, cityName: weatherData.name, conditions: weatherData.condition, countryName: weatherData.countryName, temp: weatherData.temp.toString());
            }
          },
        ),
      ),
    );
  }
}