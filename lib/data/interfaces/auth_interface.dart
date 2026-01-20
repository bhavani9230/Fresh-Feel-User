import 'package:firebase_auth/firebase_auth.dart';
import 'package:vavfoods/data/models/user_model.dart';

abstract class AuthInterface {
  Future<List<UserModel>> fetchUsersFromFirebase();

  Future<List<UserModel>> signup(
    String fullName,
    String email,
    String password,
  );

  Future<UserCredential?> login(String email, String password);
  Future<bool> loginWithGoogle();

  Future<void> logout();

  Future<void> forgotPassword(String email);

  Future<UserModel> getUserDetails(String uid);

  Future<void> updateUserAddress(String userId, String newAddress);

  Future<void> updateUserDetails(
    String userName,
    String PhoneNumber,
  );
}
