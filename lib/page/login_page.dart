import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import '../controller/auth_controller.dart';

class LoginPage extends StatelessWidget {
  final AuthController controller = Get.find();

  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _top("Login"),
            Padding(
              padding: EdgeInsets.all(30),
              child: Column(
                children: [
                  FadeInUp(
                    duration: Duration(milliseconds: 1500),
                    child: _box(),
                  ),
                  SizedBox(height: 30),
                  FadeInUp(
                    duration: Duration(milliseconds: 1500),
                    child: _btn(),
                  ),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () => Get.toNamed('/signup'),
                    child: Text("Create Account"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _top(String title) => Container(
    height: 400,
    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage('lib/images/background.jpg'),
        fit: BoxFit.fill,
      ),
    ),
    child: Center(
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 40,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );

  Widget _box() => Container(
    padding: EdgeInsets.all(8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Color.fromRGBO(143, 148, 251, 1)),
    ),
    child: Column(
      children: [
        TextField(
          controller: email,
          decoration: InputDecoration(hintText: "Email"),
        ),
        Divider(),
        TextField(
          controller: password,
          obscureText: true,
          decoration: InputDecoration(hintText: "Password"),
        ),
      ],
    ),
  );

  Widget _btn() => GestureDetector(
    onTap: () => controller.login(email.text, password.text),
    child: Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          colors: [
            Color.fromRGBO(143, 148, 251, 1),
            Color.fromRGBO(143, 148, 251, .6),
          ],
        ),
      ),
      child: Center(
        child: Text(
          "Login",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    ),
  );
}
