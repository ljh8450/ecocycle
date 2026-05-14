import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LocationProvider with ChangeNotifier {
  Position? _currentPosition;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Position? get currentPosition => _currentPosition;

  Future<void> updateLocation() async {
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    _currentPosition = position;

    // 위치 정보를 Firestore에 저장
    _firestore.collection('locations').doc('user_location').set({
      'latitude': position.latitude,
      'longitude': position.longitude,
      'timestamp': FieldValue.serverTimestamp(),
    });

    notifyListeners();
  }
}
