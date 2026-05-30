import 'package:flutter/material.dart';

class WeatherWidget extends StatelessWidget {
  String cityName;
  String countryName;
  String temp;
  String conditions;
  String icon;

  WeatherWidget({
    required this.icon,
    required this.cityName,
    required this.conditions,
    required this.countryName,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 200,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Image.network(
              icon,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "$cityName, ",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                countryName,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            conditions,
            style: TextStyle(
              fontSize: 22,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "$temp °C",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
}