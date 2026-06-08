import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/feature/authentication/model/user_model.dart';
import 'package:flutter_application_1/utits/constants/keys.dart';
import 'package:get/get.dart';

class UserRepo extends GetxController {
  static UserRepo get instance => UserRepo();
  final _db = FirebaseFirestore.instance;
  Future<void> saveUserRecord(UserModel user) async {
    try {
      await _db
          .collection(UKeys.userCollection)
          .doc(user.id)
          .set(user.toJson());
    } catch (e) {}
  }
}
