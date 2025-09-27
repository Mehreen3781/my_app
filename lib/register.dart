// ignore: unused_import
import 'package:get/get.dart';
import 'package:my_app/login.dart';
import 'package:my_app/textfield.dart';
import 'package:my_app/auth_controller.dart';
import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final AuthController authController = Get.put(AuthController());
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Register To Your Account',
                style: TextStyle(fontSize: 28, color: Colors.redAccent),
              ),
              SizedBox(height: 20),
              customTextField(
                controller: nameController,
                label: 'Enter your Full Name',
                labelColor: Colors.blue,
              ),

              SizedBox(height: 20),
              customTextField(
                controller: emailController,
                label: 'Enter your Email',
                labelColor: Colors.blue,
              ),

              SizedBox(height: 15),
              customTextField(
                controller: passController,
                label: 'Enter your Password',
                labelColor: Colors.redAccent,
                isPassword: true,
              ),
              SizedBox(height: 10),
              Obx(
                () => authController.isLoading.value
                    ? CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () {
                          authController.registerUser(
                            emailController.text.trim(),
                            passController.text,
                            nameController.text,
                          );
                        },
                        child: Text('Register'),
                      ),
              ),
              TextButton(
                onPressed: () {
                  Get.to(Login());
                },
                child: Text('login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
