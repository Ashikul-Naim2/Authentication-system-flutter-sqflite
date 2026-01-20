import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import '../controller/auth_controller.dart';

class DashboardPage extends StatelessWidget {
  final AuthController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 400,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('lib/images/background.jpg'),
                fit: BoxFit.fill,
              ),
            ),
            child: Center(
              child: FadeInDown(
                duration: Duration(milliseconds: 1500),
                child: Obx(
                  () => Text(
                    "Welcome\n${controller.userName.value}",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: FadeInUp(child: Text("Dashboard Content Here")),
            ),
          ),
        ],
      ),
    );
  }
}
