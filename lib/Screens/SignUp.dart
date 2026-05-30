import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/Provider/UserProvider.dart';
import 'package:weather_app/Screens/LoginScreen.dart';
import 'package:weather_app/Widget/TextForm.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

final nameController = TextEditingController();
final emailController = TextEditingController();
final phoneController = TextEditingController();
final passwordController = TextEditingController();
final formKey = GlobalKey<FormState>();

class _SignUpState extends State<SignUp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: formKey,
          child: Center(
            child: Column(
              children: [
                Textform(
                  controller: nameController,
                  labelName: "Name",
                  icon: Icon(Icons.verified_user),
                ),
                SizedBox(height: 24),
                Textform(
                  controller: phoneController,
                  labelName: "Phone",
                  icon: Icon(Icons.phone),
                ),
                SizedBox(height: 24),
                Textform(
                  controller: emailController,
                  labelName: "Email",
                  icon: Icon(Icons.email),
                ),
                SizedBox(height: 24),
                Textform(
                  controller: passwordController,
                  labelName: "Password",
                  icon: Icon(Icons.password),
                ),
                SizedBox(height: 24),
                Consumer<UserProvider>(
                  builder: (context, value, child) {
                    return ElevatedButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          await value.SignUp(
                            nameController.text,
                            phoneController.text,
                            emailController.text,
                            passwordController.text,
                          );

                          if (value.userModel != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text(value.userModel?.message ?? ""),
                              ),
                            );

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Sign Up Failed"),
                              ),
                            );
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadiusGeometry.circular(12),
                        ),
                      ),
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}