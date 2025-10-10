import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:spotify/core/configs/constants/app_urls.dart';
import 'package:spotify/data/models/auth/sigin_user_req.dart';
import 'package:spotify/data/models/auth/user_model.dart';
import 'package:spotify/data/models/auth/user_profile.dart';
import 'package:spotify/domain/entities/auth/user.dart';

abstract class AuthDataSources {
  Future<Either> signIn(SiginUserReq userModel);
  Future<Either> signUp(UserModel userModel);
  Future<Either> getUser();
}

class AuthDataSourcesImpl implements AuthDataSources {
  @override
  Future<Either> signIn(SiginUserReq userModel) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: userModel.email,
        password: userModel.password,
      );
      return const Right('Success Sign In');
    } on FirebaseException catch (e) {
      String message = '';
      if (e.code == 'invalid-email') {
        message = 'Địa chỉ email không hợp lệ.';
      } else if (e.code == 'invalid-credential') {
        message = 'Email hoặc mật khẩu không đúng.';
      } else {
        message = 'Đăng nhập thất bại. Vui lòng thử lại.';
      }
      return Left(message);
    }
  }

  @override
  Future<Either> signUp(UserModel userModel) async {
    try {
      var data = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: userModel.email,
        password: userModel.password,
      );

      FirebaseFirestore.instance.collection('Users').doc(data.user?.uid).set({
        'name': userModel.fullName,
        'email': data.user?.email,
      });

      return const Right('Success Sign Up');
    } on FirebaseException catch (e) {
      String message = '';
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'The account already exists for that email.';
      }
      return Left(message);
    }
  }

  @override
  Future<Either> getUser() async {
    try {
      FirebaseAuth auth = FirebaseAuth.instance;
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      var user = await firestore
          .collection('Users')
          .doc(auth.currentUser?.uid)
          .get();

      if (!user.exists) {
        return const Left("User not found");
      }

      UserProfile userProfile = UserProfile.fromMap(user.data()!);
      final photoURL = auth.currentUser?.photoURL;
      userProfile.profileImageUrl =
          (photoURL != null && photoURL != 'null' && photoURL.isNotEmpty)
          ? photoURL
          : AppURLs.defaultImage;

      User userEntity = userProfile.toEntity(auth.currentUser?.uid);
      return Right(userEntity); // ✅ Trả về dữ liệu
    } catch (e) {
      return Left(e.toString()); // ✅ Trả về lỗi nếu có
    }
  }
}
