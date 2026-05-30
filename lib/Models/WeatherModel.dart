class WeatherModel 
{
  String name;
  String countryName;
  double temp;
  String icon;
  String condition;
  WeatherModel({required this.condition , required this.countryName , required this.icon , required this.name , required this.temp});
  factory WeatherModel.FromJson(Map<String , dynamic>Json)
  {
    return WeatherModel(
      name: Json['location']['name'],
      condition: Json['current']['condition']['text'],
      countryName: Json['location']['country'],
      icon: Json['current']['condition']['icon'],
      temp: Json['current']['temp_c'],
    );
  }
}