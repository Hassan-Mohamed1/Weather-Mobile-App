import 'package:flutter/material.dart';
import 'package:weather_app/Screens/WeatherPage.dart';
import 'package:weather_app/Widget/SearchWidget.dart';

class SearchPage extends StatelessWidget {
  
  SearchPage({super.key});

  @override
  final cityController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search City"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key:formKey ,
          child: Column(
            children: [
              Formfield(controller: cityController, icon: Icon(Icons.search), labelName: "City Name"),
              SizedBox(height: 24,),
              ElevatedButton(
                onPressed: ()async {
                  if(formKey.currentState!.validate())
                  {
                    await Navigator.push(context, MaterialPageRoute(builder: (context) =>WeatherPage(cityName: cityController.text,),));
                  }
                  else{
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Please Enter City Name"))
                    );
                  }
                },
                child: Text("Search"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}