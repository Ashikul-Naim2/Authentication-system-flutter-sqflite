import 'package:get/get.dart';
import '../databse/db.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final DBHelper db = DBHelper.instance;

  RxString userName = ''.obs;
//sign up
  Future<void> signup(String name, String email, String password) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }

    bool success = await db.signupUser(
      UserModel(name: name, email: email, password: password),
    );

    if (success) {
      userName.value = name;
      Get.offAllNamed('/dashboard');
    } else {
      Get.snackbar("Error", "Email already exists");
    }
  }
// login
  Future<void> login(String email, String password) async {
    final user = await db.loginUser(email, password);

    if (user != null) {
      userName.value = user.name;
      Get.offAllNamed('/dashboard');
    } else {
      Get.snackbar("Error", "Invalid credentials");
    }
  }
// log out
  void logout() {
    userName.value = '';
    Get.offAllNamed('/login');
  }
}
