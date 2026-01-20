import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import '../controller/auth_controller.dart';

class SignupPage extends StatelessWidget {
  final AuthController controller = Get.find();

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _top("Signup"),
            Padding(
              padding: EdgeInsets.all(30),
              child: Column(
                children: [
                  FadeInUp(
                    duration: Duration(milliseconds: 1800),
                    child: _input(),
                  ),
                  SizedBox(height: 30),
                  FadeInUp(
                    duration: Duration(milliseconds: 1900),
                    child: _btn(),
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

  Widget _input() => Column(
    children: [
      TextField(
        controller: name,
        decoration: InputDecoration(hintText: "Name"),
      ),
      TextField(
        controller: email,
        decoration: InputDecoration(hintText: "Email"),
      ),
      TextField(
        controller: password,
        obscureText: true,
        decoration: InputDecoration(hintText: "Password"),
      ),
    ],
  );

  Widget _btn() => GestureDetector(
    onTap: () => controller.signup(name.text, email.text, password.text),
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
          "Signup",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    ),
  );
}
