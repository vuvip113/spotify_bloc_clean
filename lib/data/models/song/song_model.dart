// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:spotify/domain/entities/song/song.dart';

class SongModel extends SongEntity {
  SongModel({
    required super.title,
    required super.artist,
    required super.duration,
    required super.releaseDate,
    required super.isFavor,
    required super.songId,
  });

  SongModel copyWith({
    String? title,
    String? artist,
    String? duration,
    Timestamp? releaseDate,
    bool? isFavor,
    String? songId,
  }) {
    return SongModel(
      title: title ?? this.title,
      artist: artist ?? this.artist,
      duration: duration ?? this.duration,
      releaseDate: releaseDate ?? this.releaseDate,
      isFavor: isFavor ?? this.isFavor,
      songId: songId ?? this.songId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'artist': artist,
      'duration': duration,
      'releaseDate': releaseDate,
      'isFavor': isFavor,
      'songId': songId,
    };
  }

  factory SongModel.fromMap(Map<String, dynamic> map) {
    return SongModel(
      title: map['title'] as String,
      artist: map['artist'] as String,
      duration: map['duration'] as String,
      releaseDate: Timestamp.fromMillisecondsSinceEpoch(
        (map['releaseDate'] as Timestamp).millisecondsSinceEpoch,
      ),
      isFavor: map['isFavor'] ?? false, // 🔥 KHẮC PHỤC LỖI NULL
      songId: map['songId'] ?? '', // 🔥 KHẮC PHỤC LỖI NULL
    );
  }

  String toJson() => json.encode(toMap());

  factory SongModel.fromJson(String source) =>
      SongModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SongModel(title: $title, artist: $artist, duration: $duration, releaseDate: $releaseDate, isFavor: $isFavor, songId: $songId)';
  }

  @override
  bool operator ==(covariant SongModel other) {
    if (identical(this, other)) return true;

    return other.title == title &&
        other.artist == artist &&
        other.duration == duration &&
        other.releaseDate == releaseDate &&
        other.isFavor == isFavor &&
        other.songId == songId;
  }

  @override
  int get hashCode {
    return title.hashCode ^
        artist.hashCode ^
        duration.hashCode ^
        releaseDate.hashCode ^
        isFavor.hashCode ^
        songId.hashCode;
  }
}
