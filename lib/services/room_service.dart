import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/room.dart';

class RoomService extends ChangeNotifier {
  final _db = FirebaseDatabase.instance.ref('rooms');
  final List<Room> _rooms = [];
  List<Room> get rooms => List.unmodifiable(_rooms);
  bool _loading = true;
  bool get loading => _loading;

  RoomService() {
    _db.onValue.listen((event) {
      final data = event.snapshot.value as Map?;
      if (data == null) {
        _rooms.clear();
      } else {
        _rooms
          ..clear()
          ..addAll(data.entries.map(
                (e) => Room.fromJson(e.key, Map<String, dynamic>.from(e.value)),
          ));
      }
      _db.once().then((snapshot) {
        _loading = false;
        notifyListeners();
      });
      notifyListeners();
    });
  }

  Future<Room> createRoom(String title) async {
    final id = Random().nextInt(999999).toString().padLeft(6, '0');
    final newRoom = Room(
      id: id,
      title: title,
      listeners: 1,
      live: true,
    );

    await _db.child(id).set(newRoom.toJson());
    return newRoom;
  }

  Future<void> endRoom(String id) async {
    await _db.child(id).update({"live": false});
  }

  Future<void> joinRoom(String id) async {
    final ref = _db.child(id).child("listeners");
    final snap = await ref.get();
    final current = (snap.value as int?) ?? 0;
    await ref.set(current + 1);
  }
}
