import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomm/core/constants/firebase_constants.dart';
import 'package:ecomm/core/error/exceptions.dart';
import 'package:ecomm/features/auth/domain/usecases/login_usecase.dart';
import 'package:ecomm/features/auth/domain/usecases/register_usecase.dart';
import 'package:ecomm/features/profile/data/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRemoteDataSource {
  Future<String> loginUser(LoginParams params);
  Future<String> registerUser(RegisterParams params);
  Future<void> logoutUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
  });

  @override
  Future<String> loginUser(LoginParams params) async {
    try {
      UserCredential userCredential = await firebaseAuth
          .signInWithEmailAndPassword(
            email: params.email,
            password: params.password,
          );
      return userCredential.user!.uid;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw AuthException('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        throw AuthException('Wrong password provided for that user.');
      } else if (e.code == 'invalid-credential') {
        throw AuthException('The credentials provided are invalid or expired.');
      }
      throw ServerException();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<String> registerUser(RegisterParams params) async {
    try {
      UserCredential userCredential = await firebaseAuth
          .createUserWithEmailAndPassword(
            email: params.email,
            password: params.password,
          );
      await _createUser(
        userCredential: userCredential,
        email: params.email,
        fullName: params.fullName,
      );
      return userCredential.user!.uid;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw AuthException('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        throw AuthException('The account already exists for that email.');
      }
      throw ServerException();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> logoutUser() async {
    try {
      await firebaseAuth.signOut();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<void> _createUser({
    required UserCredential userCredential,
    required String email,
    required String fullName,
  }) async {
    try {
      String userId = userCredential.user!.uid;
      final userModel = UserModel(
        userId: userId,
        fullName: fullName.toLowerCase(),
        email: email,
        createdAt: DateTime.now(),
      );
      await firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(userId)
          .set(userModel.toJson());
    } catch (e) {
      await userCredential.user?.delete();
      throw ServerException(e.toString());
    }
  }
}
