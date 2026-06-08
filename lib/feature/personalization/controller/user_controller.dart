import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/data/repostitory/user/user_repo.dart';
import 'package:flutter_application_1/feature/authentication/model/user_model.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();
  final _userrepository = Get.put(UserRepo());
  Future<void> saveUserCredential(UserCredential user) async {
    try {
      final nameParts = UserModel.nameParts(user.user?.displayName!);
      final userName = user.user?.displayName;
      UserModel userModel = UserModel(
          id: user.user!.uid,
          firstName: nameParts[0],
          lastName: nameParts.length > 1 ? nameParts.sublist(1).join("") : "",
          username: userName!,
          email: user.user?.email ?? "",
          phoneNumber: user.user?.phoneNumber ?? "",
          profilePicture: user.user?.photoURL ?? "");
      await _userrepository.saveUserRecord(userModel);
    } catch (e) {}
  }
}
