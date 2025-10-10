import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:spotify/data/models/song/song_model.dart';
import 'package:spotify/domain/usecases/song/is_favor.dart';
import 'package:spotify/service_locator.dart';

abstract class SongDataSource {
  Future<Either<String, List<SongModel>>> getSongs();
  Future<Either<String, List<SongModel>>> getPlaylist();
  Future<Either> addOrRemoveFavor(String songId);
  Future<bool> isFavor(String songId);
  Future<Either> getFavors();
}

class SongDataSourceImpl implements SongDataSource {
  @override
  Future<Either<String, List<SongModel>>> getSongs() async {
    try {
      List<SongModel> songs = [];

      var snapshot = await FirebaseFirestore.instance
          .collection('Songs')
          .orderBy('releaseDate', descending: true)
          .limit(3)
          .get();
      for (var doc in snapshot.docs) {
        bool isFavorite = await sl<IsFavor>().call(params: doc.reference.id);
        final song = SongModel.fromMap(doc.data());
        final updatedSong = song.copyWith(
          isFavor: isFavorite,
          songId: doc.reference.id,
        );
        songs.add(updatedSong);
      }

      return Right(songs); // ✅ Trả về danh sách bài hát
    } catch (e) {
      return Left('Lỗi khi lấy danh sách bài hát: $e');
    }
  }

  @override
  Future<Either<String, List<SongModel>>> getPlaylist() async {
    try {
      List<SongModel> songs = [];

      var snapshot = await FirebaseFirestore.instance
          .collection('Songs')
          .orderBy('releaseDate', descending: true)
          .get();

      for (var doc in snapshot.docs) {
        bool isFavorite = await sl<IsFavor>().call(params: doc.reference.id);
        final song = SongModel.fromMap(doc.data());
        final updatedSong = song.copyWith(
          isFavor: isFavorite,
          songId: doc.reference.id,
        );
        songs.add(updatedSong);
      }

      return Right(songs); // ✅ Trả về danh sách bài hát
    } catch (e) {
      print(e);
      return Left('Lỗi khi lấy danh sách bài hát: $e');
    }
  }

  @override
  Future<Either> addOrRemoveFavor(String songId) async {
    try {
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      final FirebaseAuth auth = FirebaseAuth.instance;
      var user = auth.currentUser;
      String uid = user!.uid;
      late bool isFavor;

      QuerySnapshot favoriteSongs = await firestore
          .collection('Users')
          .doc(uid)
          .collection('Favorites')
          .where('songId', isEqualTo: songId)
          .get();

      if (favoriteSongs.docs.isNotEmpty) {
        await favoriteSongs.docs.first.reference.delete();
        isFavor = false;
      } else {
        await firestore
            .collection('Users')
            .doc(uid)
            .collection('Favorites')
            .add({'songId': songId, 'addedAt': Timestamp.now()});
        isFavor = true;
      }
      return Right(isFavor);
    } catch (e) {
      debugPrint(e.toString());
      return Left(e);
    }
  }

  @override
  Future<bool> isFavor(String songId) async {
    try {
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      final FirebaseAuth auth = FirebaseAuth.instance;
      var user = auth.currentUser;
      String uid = user!.uid;

      QuerySnapshot favoriteSongs = await firestore
          .collection('Users')
          .doc(uid)
          .collection('Favorites')
          .where('songId', isEqualTo: songId)
          .get();

      if (favoriteSongs.docs.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  @override
  Future<Either> getFavors() async {
    try {
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      final FirebaseAuth auth = FirebaseAuth.instance;
      var user = auth.currentUser;
      String uid = user!.uid;
      List<SongModel> favoriteSongModels = [];

      QuerySnapshot favoriteSongs = await firestore
          .collection('Users')
          .doc(uid)
          .collection('Favorites')
          .get();

      for (var doc in favoriteSongs.docs) {
        String songId = doc['songId'];
        var song = await firestore.collection('Songs').doc(songId).get();
        SongModel songModel = SongModel.fromMap(song.data()!);
        favoriteSongModels.add(songModel);
      }

      return Right(favoriteSongModels);
    } catch (e) {
      return Left(e);
    }
  }
}
