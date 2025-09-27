import 'package:get/get.dart';
import 'package:my_app/register.dart';
import 'package:my_app/textfield.dart';
import 'package:my_app/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:my_app/deshboard.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final AuthController authController = Get.put(AuthController());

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
                'Login To Your Account',
                style: TextStyle(
                  fontSize: 28,
                  color: const Color.fromARGB(255, 94, 21, 21),
                ),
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
                          authController.loginUser(
                            emailController.text.trim(),
                            passController.text.trim(),
                          );
                        },
                        child: Text('Login'),
                      ),
              ),
              TextButton(
                onPressed: () {
                  Get.to(Register());
                },
                child: Text('Create Account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
