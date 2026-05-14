import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/food.dart';

class FoodService {
  final CollectionReference _foodsCollection =
      FirebaseFirestore.instance.collection('foods');

  Future<List<Food>> fetchFoods() async {
    final querySnapshot = await _foodsCollection.get();
    return querySnapshot.docs.map((doc) {
      return Food(
        id: doc.id,
        name: doc['name'],
        price: doc['price'],
        description: doc['description'],
        latitude: doc['latitude'], // 위치 정보 가져오기
        longitude: doc['longitude'], // 위치 정보 가져오기
      );
    }).toList();
  }

  Future<void> addFood(Food food) async {
    await _foodsCollection.add({
      'name': food.name,
      'price': food.price,
      'description': food.description,
      'latitude': food.latitude, // 위치 정보 저장
      'longitude': food.longitude, // 위치 정보 저장
    });
  }
}
