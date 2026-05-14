import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecocycle/models/food.dart';

class FoodProvider extends ChangeNotifier {
  List<Food> _foods = [];
  bool _isLoading = false;

  List<Food> get foods => _foods;
  bool get isLoading => _isLoading;

  Future<void> fetchFoods() async {
    _isLoading = true;
    notifyListeners();

    try {
      final QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection('foods').get();
      _foods = snapshot.docs
          .map((doc) => Food.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching foods: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addFood(Food food) async {
    try {
      await FirebaseFirestore.instance.collection('foods').add(food.toJson());
      _foods.add(food);
      notifyListeners();
    } catch (e) {
      print('Error adding food: $e');
    }
  }

  void removeFood(String id) {
    _foods.removeWhere((food) => food.id == id);
    notifyListeners();
  }
}
