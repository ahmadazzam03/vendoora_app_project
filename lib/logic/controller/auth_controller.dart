import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:test_app/logic/bindings/all_binding.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/screens/auth/login_screen.dart';
import 'package:test_app/view/screens/main_screen.dart';

class AuthController extends GetxController {
  bool isVisible = false;

  bool isCheckBox = false;
  //To Show UserName In Setting page

  var displayUserName = ''.obs;
  var displayUserPhoto = ''.obs;
  var displayUserEmail = ''.obs;

  // here to getStorage in signIn and signOut ....

  var isSignedIn = false;
  final GetStorage authBox = GetStorage();

  // ---- close here GetStorage ....

  FirebaseAuth auth = FirebaseAuth.instance;

  final GoogleSignIn googleSignIn = GoogleSignIn();

  User? get userProfile => auth.currentUser;

  @override
  void onInit() {
    displayUserName.value = (userProfile != null
        ? userProfile!.displayName
        : "")!;
    displayUserPhoto.value = (userProfile != null
        ? userProfile!.photoURL
        : "")!;
    displayUserEmail.value = (userProfile != null ? userProfile!.email : "")!;
    super.onInit();
  }

  void visible() {
    isVisible = !isVisible;
    update();
  }

  void checkBox() {
    isCheckBox = !isCheckBox;
    update();
  }

  //Here Firebase
  //Firebase Auth

  void signUpUsingFirebase({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      await auth
          .createUserWithEmailAndPassword(email: email, password: password)
          .then((value) {
            displayUserName.value = name;
            auth.currentUser!.updateDisplayName(name);
          });

      update();
      Get.off(() => MainScreen(), binding: AllBindings());
    } on FirebaseAuthException catch (e) {
      String title = e.code.toString().replaceAll(RegExp('-'), ' ').capitalize!;
      String message = '';
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'The account already exists for that email.';
      } else {
        message = e.message.toString();
      }

      Get.snackbar(
        title,
        message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: mainColor,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error!',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: mainColor,
        colorText: Colors.white,
      );
    }
  }

  //Login Using Firebase..

  void logInUsingFirebase({
    required String email,
    required String password,
  }) async {
    try {
      await auth
          .signInWithEmailAndPassword(email: email, password: password)
          .then(
            (value) => displayUserName.value = auth.currentUser!.displayName!,
          );

      isSignedIn = true;
      authBox.write('auth', isSignedIn);
      update();

      Get.off(() => MainScreen(), binding: AllBindings());
    } on FirebaseAuthException catch (e) {
      String title = e.code.toString().replaceAll(RegExp('-'), ' ').capitalize!;
      String message = '';
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided for that user.';
      } else {
        message = e.message.toString();
      }

      Get.snackbar(
        title,
        message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: mainColor,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error!',
        e.toString(),
        backgroundColor: mainColor,
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.white,
      );
    }
  }

  //here we reset Password

  void resetPassword({required String email}) async {
    try {
      await auth.sendPasswordResetEmail(email: email);

      update();
      Get.back();
    } on FirebaseAuthException catch (e) {
      String title = e.code.toString().replaceAll(RegExp('-'), ' ').capitalize!;
      String message = '';
      if (e.code == 'email-already-in-use') {
        message = 'The account already exists for that email.';
      } else {
        message = e.message.toString();
      }

      Get.snackbar(
        title,
        message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: mainColor,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error!',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: mainColor,
        colorText: Colors.white,
      );
    }
  }

  //here we will sigUp with google email..

  void googleSignUpApp() async {
    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      displayUserName.value = googleUser!.displayName!;
      displayUserPhoto.value = googleUser.photoUrl ?? " ";
      displayUserEmail.value = googleUser.email;

      // start here ...
      //  To Show Google email on the resgister firebase email ..

      GoogleSignInAuthentication googleSignInAuthentication =
          await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleSignInAuthentication.idToken,
        accessToken: googleSignInAuthentication.accessToken,
      );

      await auth.signInWithCredential(credential);

      // End Here ...

      isSignedIn = true;
      authBox.write('auth', isSignedIn);

      update();
      Get.off(() => MainScreen(), binding: AllBindings());
    } on Exception catch (e) {
      Get.snackbar(
        'Error!',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: mainColor,
        colorText: Colors.white,
      );
    }
  }

  void signOutFormApp() async {
    try {
      await auth.signOut();
      await googleSignIn.signOut();
      displayUserName.value = '';
      displayUserPhoto.value = '';

      isSignedIn = false;
      authBox.write('auth', isSignedIn);

      update();
      Get.offAll(LoginScreen());
    } on Exception catch (e) {
      Get.snackbar(
        'Error!',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: mainColor,
        colorText: Colors.white,
      );
    }
  }
}
