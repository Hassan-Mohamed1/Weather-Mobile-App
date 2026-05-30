class UserModel 
{
  bool status;
  String message;
  UserModel({required this.message , required this.status});
  factory UserModel.FromJson(Map<String,dynamic>Json)
  {
    return UserModel(
      message: Json['message'],
      status: Json['status']
    );
  }
}