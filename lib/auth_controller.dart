import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:my_app/login.dart';
import 'package:my_app/deshboard.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var isLoading = false.obs;

  Future<void> registerUser(String email, String pass, String name) async {
    try {
      isLoading.value = true;
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: pass);

      User? user = userCredential.user;

      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'fullName': name,
        'email': email,
      });

      if (user != null && !user.emailVerified) {
        await _auth.currentUser!.sendEmailVerification();

        Get.snackbar("Account Created", "Verification Mail Sent");
      }

      Get.to(Login());
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loginUser(String email, String pass) async {
    try {
      isLoading.value = true;
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: pass,
      );

      User? user = userCredential.user;

      if (user != null && !user.emailVerified) {
        await _auth.currentUser!.sendEmailVerification();
        Get.snackbar("Verification Failed", "Please verify your email first");
      } else {
        Get.offAll(const Deshboard());
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    _auth.signOut();
    Get.offAll(Login());
  }
}
