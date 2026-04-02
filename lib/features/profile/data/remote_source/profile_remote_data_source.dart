import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomm/core/constants/firebase_constants.dart';
import 'package:ecomm/core/error/exceptions.dart';
import 'package:ecomm/features/profile/data/model/user_model.dart';

abstract class ProfileRemoteDataSource {
  Future<void> updateProfile(UserModel user);
  Future<UserModel> fetchProfile(String userId);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore firestore;

  ProfileRemoteDataSourceImpl(this.firestore);

  @override
  Future<UserModel> fetchProfile(String userId) async {
    try {
      final doc = await firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(userId)
          .get();

      if (!doc.exists) throw ServerException('User not found');

      return UserModel.fromJson(doc.data() as Map<String, dynamic>);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> updateProfile(UserModel user) async {
    try {
      await firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(user.userId)
          .update(user.toJson());
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
