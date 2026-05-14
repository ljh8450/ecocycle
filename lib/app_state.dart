import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  @override
  MyHomePageState createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Map<String, dynamic>> _foodItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchFoodItems(); // 초기화 시 데이터 불러오기
  }

  Future<void> _fetchFoodItems() async {
    try {
      QuerySnapshot querySnapshot =
          await _firestore.collection('food_items').orderBy('timestamp').get();
      setState(() {
        _foodItems = querySnapshot.docs
            .map((doc) => doc.data() as Map<String, dynamic>)
            .toList();
        _isLoading = false; // 데이터 로딩 완료
      });
    } catch (e) {
      print('데이터 가져오기 실패: $e');
      setState(() {
        _isLoading = false; // 로딩 중 오류 발생 시에도 로딩 완료로 설정
      });
    }
  }

  Future<void> _addFoodItem(String foodName, String description) async {
    try {
      await _firestore.collection('food_items').add({
        'name': foodName,
        'description': description,
        'timestamp': FieldValue.serverTimestamp(),
      });
      print('음식이 성공적으로 저장되었습니다!');
      _fetchFoodItems(); // 데이터 추가 후 다시 불러오기
    } catch (e) {
      print('저장 실패: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('음식물 중개 어플'),
      ),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              _addFoodItem('Pizza', 'Delicious cheese pizza');
            },
            child: Text('음식 저장하기'),
          ),
          Expanded(
            child: _isLoading
                ? Center(
                    child: CircularProgressIndicator()) // 로딩 중일 때 로딩 스피너 표시
                : _foodItems.isEmpty
                    ? Center(child: Text('저장된 데이터가 없습니다.'))
                    : ListView.builder(
                        itemCount: _foodItems.length,
                        itemBuilder: (context, index) {
                          final data = _foodItems[index];
                          return ListTile(
                            title: Text(data['name']),
                            subtitle: Text(data['description']),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
