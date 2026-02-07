import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_winter_firebase/features/home/data/model/app_user_model.dart';

class FirebaseDbService {
  FirebaseDbService._();

  static final FirebaseFirestore _firebaseFirestore =
      FirebaseFirestore.instance;
  static final FirebaseDbService instance = FirebaseDbService._();

  Future<void> createProfile(AppUserModel appUserModel) async {
    try {
      await _firebaseFirestore
          .collection('users')
          .doc(appUserModel.uid)
          .set(appUserModel.toMap());
    } on FirebaseException catch (e) {
      rethrow;
    }
  }

  Future<void> updateProfile(AppUserModel appUserModel) async {
    try {
      await _firebaseFirestore
          .collection('users')
          .doc(appUserModel.uid)
          .update(appUserModel.toMap());
    } on FirebaseException catch (e) {
      rethrow;
    }
  }

  Future<AppUserModel> getProfile(String uid) async {
    try {
      DocumentSnapshot doc =
          await _firebaseFirestore.collection('users').doc(uid).get();
      Map<String, dynamic> userData = Map.from(
        doc.data() as Map<String, dynamic>,
      );
      debugPrint('service ${userData}');
      AppUserModel appUserModel = AppUserModel.fromMap(userData);
      debugPrint('service ${appUserModel.toString()}');
      return appUserModel;
    } on FirebaseException catch (e) {
      rethrow;
    }
  }
}
