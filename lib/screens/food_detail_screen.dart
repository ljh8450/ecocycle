import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/food.dart';

class FoodDetailScreen extends StatelessWidget {
  final Food food;

  FoodDetailScreen({required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(food.name),
        backgroundColor: Colors.lightGreen,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              food.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(food.description),
            SizedBox(height: 16),
            Text(
              'Price: ${food.price}원',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 16),
            Expanded(
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(food.latitude, food.longitude),
                  zoom: 14.0,
                ),
                onMapCreated: (GoogleMapController controller) {
                  // 필요한 경우 컨트롤러를 사용할 수 있습니다.
                },
                markers: {
                  Marker(
                    markerId: MarkerId('foodLocation'),
                    position: LatLng(food.latitude, food.longitude),
                    infoWindow: InfoWindow(
                      title: food.name,
                      snippet: food.description,
                    ),
                  ),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
