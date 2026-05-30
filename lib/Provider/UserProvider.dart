import 'package:flutter/material.dart';
import 'package:weather_app/Models/UserModel.dart';
import 'package:weather_app/Service/UserService.dart';

class UserProvider extends ChangeNotifier
{
  UserModel?userModel;
  Future<void>SignUp(String name , String phone , String email,String password)async
  {
    userModel = await UserService.SignUp(name, phone, email, password);
    notifyListeners();
  }

  Future<void>Login(String email,String password)async
  {
    userModel = await UserService.Login(email, password);
    notifyListeners();
  }
}