import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthService {
  // GOOGLE SIGN IN
  // Future<UserCredential> signInWithGoogle() async {
  //   final GoogleSignIn googleSignIn = GoogleSignIn(
  //     clientId: 'AIzaSyDQ4l-9rEWzC6X9Owvg-GNn_m-QCyn0kJU.apps.googleusercontent.com',
  //   );

  //   final GoogleSignInAccount? getUser = await googleSignIn.signIn(); // get user
  //   final GoogleSignInAuthentication? getAuth = await getUser?.authentication; // get authentication
  //   final credentails = GoogleAuthProvider.credential(
  //     accessToken: getAuth?.accessToken,
  //     idToken: getAuth?.idToken,
  //   );
  //   return await FirebaseAuth.instance.signInWithCredential(credentails);
  // }

  // Future<UserCredential> signInWithGoogle() async {
  //   final GoogleSignIn googleSignIn = GoogleSignIn();

  //   final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
  //   if (googleUser == null) {
  //     throw Exception("Google sign-in aborted by user");
  //   }

  //   final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

  //   if (googleAuth.idToken == null && googleAuth.accessToken == null) {
  //     throw Exception("Missing Google Auth Tokens");
  //   }

  //   final credential = GoogleAuthProvider.credential(
  //     accessToken: googleAuth.accessToken,
  //     idToken: googleAuth.idToken,
  //   );

  //   return await FirebaseAuth.instance.signInWithCredential(credential);
  // }

  // GOOGLE SIGN OUT
  // Future<void> signOutFromGoogle() async {
  //   await FirebaseAuth.instance.signOut(); // Sign out from Firebase
  //   await GoogleSignIn().signOut(); // Also sign out from Google
  // }

  // GOOGLE UPDATE USER PROFILE
  Future<void> updateUserGoogleProfile(String firstName, String lastName) async {
    User? user = FirebaseAuth.instance.currentUser;

// merge first and last name into a full name
    final displayName = '$firstName $lastName';

    if (user != null) {
      try {
        await FirebaseAuth.instance.currentUser?.updateProfile(
          displayName: displayName,
        );
        await user.reload(); // refresh the user
        user = FirebaseAuth.instance.currentUser;
      } catch (e) {
        debugPrint('Failed to update profile: $e');
      }
    } else {
      debugPrint('No user is signed in.');
    }
  }
}



  // ------------- Abandoned Code ----------------

  // GOOGLE SIGN IN WITH EMAIL AND PASSWORD
  // Future<void> signInWithEmailAndPassword(String emailAddress, String password) async {
  //   debugPrint('Trying login: $emailAddress - $password');
  //   try {
  //     await FirebaseAuth.instance.signInWithEmailAndPassword(
  //       email: emailAddress.trim(),
  //       password: password,
  //     );
  //   } on FirebaseAuthException catch (e) {
  //     debugPrint('FirebaseAuthException: ${e.code} - ${e.message}');
  //    return null;
  //   } catch (e) {
  //     debugPrint('Other error: $e');
  //     return null;
  //   }
  // }