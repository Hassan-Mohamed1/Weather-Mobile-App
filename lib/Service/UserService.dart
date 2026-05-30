import 'package:dio/dio.dart';
import 'package:weather_app/Models/UserModel.dart';

class UserService
{
  static Dio dio = Dio();
  static SignUp(String name , String phone , String email,String password)async
  {
    Response response = await dio.post('https://elsewedyteam.runasp.net/api/Register/AddUser',
    data: {
    "Email": email,
    "Name": name,
    "Password": password,
    "Phone": phone
    }
    );
    if(response.statusCode == 200)
    {
      if(response.data['status']==true)
      {
        return UserModel.FromJson(response.data);
      }
    }
    else
    {
      print(response.statusCode);
      throw Exception("Error ${response.statusCode}");
    }
  }



  static Login(String email,String password)async
  {
    Response response = await dio.post('https://elsewedyteam.runasp.net/api/Login/CheckUser',
    data: {
    "Email": email,
    "Password": password,
    }
    );
    if(response.statusCode == 200)
    {
      if(response.data['status']==true)
      {
        return UserModel.FromJson(response.data);
      }
    }
    else
    {
      print(response.statusCode);
      throw Exception("Error ${response.statusCode}");
    }
  }
}