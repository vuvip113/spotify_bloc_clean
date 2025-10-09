import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify/data/models/auth/sigin_user_req.dart';
import 'package:spotify/data/models/auth/user_model.dart';

abstract class AuthDataSources {
  Future<Either> signIn(SiginUserReq userModel);
  Future<Either> signUp(UserModel userModel);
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
}
