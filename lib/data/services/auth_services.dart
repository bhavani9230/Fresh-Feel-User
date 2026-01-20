import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vavfoods/data/interfaces/auth_interface.dart';
import 'package:vavfoods/data/models/user_model.dart';
import 'package:vavfoods/globals/globals.dart';

class FirebaseAuthServices implements AuthInterface {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn();

  // Signup method implementation

  @override
  Future<List<UserModel>> fetchUsersFromFirebase() async {
    List<UserModel> userList = [];
    try {
      QuerySnapshot snapshot =
          await firebaseFirestore.collection('users').get();
      for (var doc in snapshot.docs) {
        userList.add(UserModel.fromMap(doc.data() as Map<String, dynamic>));
      }
    } catch (e) {
      print("Error in fetching users: $e");
    }
    return userList;
  }

  @override
  Future<List<UserModel>> signup(
    String fullName,
    String email,
    String password,
  ) async {
    List<UserModel> userList = [];
    try {
      UserCredential userCredential =
          await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userCredential.user!.sendEmailVerification();

      String? fcmToken = await FirebaseMessaging.instance.getToken();
     
      SharedPreferences prefs = await SharedPreferences.getInstance();
      Globals.userId = userCredential.user!.uid;
      await prefs.setString('uid', userCredential.user!.uid);
      // Add the user data to Firestore
      UserModel userModel = UserModel(
        userId: userCredential.user!.uid,
        fullName: fullName,
        email: email,
        phoneNumber: '',
        role: UserRole.Customer,
        userDeviceToken: fcmToken!,
        userImg: '',
        createdAt: Timestamp.now(),
        updatedAt: Timestamp.now(),
        password: password,
      );
      await firebaseFirestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(userModel.toMap());

      final userList = await fetchUsersFromFirebase();
      return userList;
    } on FirebaseAuthException catch (e) {
      // print("Error during signup: $e");
      if (e.code == 'email-already-in-use') {
        throw Exception(
            "This email is already registered. Please use another email.");
      } else {
        print("Error during signup: $e");
        throw Exception("An error occurred during signup.");
      }
    }
    // return userList;
  }

  // Login method implementation
// auth_service.dart
  @override
  Future<UserCredential?> login(String email, String password) async {
    try {
      UserCredential userCredential =
          await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
       String userId = userCredential.user!.uid;
      String? deviceToken = await FirebaseMessaging.instance.getToken();
      if (deviceToken != null) {
        await Globals.firestore
            .collection('users')
            .doc(userId)
            .update({'userDeviceToken': deviceToken});
      }

      if (userCredential.user!.emailVerified) {
        final userList = await fetchUsersFromFirebase();

        // Find the logged-in user from the fetched list based on their UID
        final matchingUsers =
            userList.where((user) => user.userId == userCredential.user!.uid);

        if (matchingUsers.isNotEmpty) {
          final loggedInUser = matchingUsers.first;

          // Check if loggedInUser is active and has the Customer role
          if (loggedInUser.isActive && loggedInUser.role == UserRole.Customer) {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            Globals.userId = userCredential.user!.uid;
            await prefs.setString('uid', userCredential.user!.uid);
            return userCredential;
          } else {
            throw Exception(
                "Your account is inactive or you do not have the Customer role.");
          }
        } else {
          throw Exception("No user found with the given UID.");
        }
      } else {
        throw Exception("Email not verified.");
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw Exception("No user found for this email.");
      } else if (e.code == 'wrong-password') {
        throw Exception("Incorrect password. Please try again.");
      } else {
        print("Unhandled FirebaseAuthException: ${e.code}");
        throw Exception("Login failed. Please check your credentials.");
      }
    } catch (e) {
      print("Error during login: $e");
      throw Exception("An unknown error occurred during login.");
    }
  }

  //google login

  @override
  Future<bool> loginWithGoogle() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      UserCredential userCredential;
      if (kIsWeb) {
        final GoogleAuthProvider googleProvider = GoogleAuthProvider();
        userCredential = await firebaseAuth.signInWithPopup(googleProvider);
      } else {
        // final GoogleSignIn googleSignIn = GoogleSignIn();
        final GoogleSignInAccount? googleSignInAccount =
            await googleSignIn.signIn();

        if (googleSignInAccount == null) {
          // User canceled the sign-in
          return false;
        }

        final GoogleSignInAuthentication googleSignInAuthentication =
            await googleSignInAccount.authentication;
        final AuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleSignInAuthentication.accessToken,
          idToken: googleSignInAuthentication.idToken,
        );
        userCredential = await firebaseAuth.signInWithCredential(credential);
      }

      final User? user = userCredential.user;
      if (user != null) {
        Globals.userId = userCredential.user!.uid;
        await prefs.setString('uid', userCredential.user!.uid);
        final userDoc =
            FirebaseFirestore.instance.collection('users').doc(user.uid);

        String? fcmToken = await FirebaseMessaging.instance.getToken();

        UserModel userModel = UserModel(
          userId: user.uid,
          fullName: user.displayName ?? '',
          email: user.email ?? '',
          phoneNumber: user.phoneNumber ?? '',
          role: UserRole.Customer,
          userDeviceToken: fcmToken!,
          userImg: '',
          createdAt: Timestamp.now(),
          updatedAt: Timestamp.now(),
          password: '',
        );
        await userDoc.set(userModel.toMap(), SetOptions(merge: true));
      }

      return true;
    } catch (e) {
      print("Error during Google sign-in: $e");
      return false;
    }
  }

  // Logout method implementation
  @override
  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      if (await googleSignIn.isSignedIn()) {
        await googleSignIn.signOut().catchError((error) {
          print("Google sign out error : $error");
        });
        await prefs.remove('uid');
      }
      await prefs.remove('uid');
      await firebaseAuth.signOut();
      print("Successfully logged out");
    } catch (e) {
      print("Error during logout: $e");
      rethrow;
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
    } catch (e) {
      print("Error in sending password reset email: $e");
    }
  }

  @override
  Future<UserModel> getUserDetails(String uid) async {
    try {
      DocumentSnapshot documentSnapshot =
          await Globals.firestore.collection('users').doc(uid).get();
      if (documentSnapshot.exists) {
        return UserModel.fromMap(
            documentSnapshot.data() as Map<String, dynamic>);
      } else {
        print("No User found $uid");
        throw Exception("User not found");
      }
    } catch (e) {
      print("Error fetching user details: $e");
      throw Exception("Error fetching user details");
    }
  }

  @override
  Future<void> updateUserDetails(
    String userName,
    String phoneNumber,
  ) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print('User not logged in');
        return;
      }

      DocumentReference docRef =
          Globals.firestore.collection('users').doc(user.uid);
      await docRef.update({
        "fullName": userName,
      });
    } catch (e) {
      print("error in updating the user details  $e");
    }
  }

  @override
  Future<void> updateUserAddress(String userId, String newAddress) async {
    try {
      await Globals.firestore.collection('users').doc(userId).update({
        'address': newAddress,
      });
      print("User address updated successfully");
    } catch (e) {
      print("Failed to update address: $e");
      rethrow;
    }
  }
}
