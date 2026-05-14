import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../providers/food_provider.dart';

class MapScreen extends StatefulWidget {
  @override
  MapScreenState createState() => MapScreenState();
}

class MapScreenState extends State<MapScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Map'),
        backgroundColor: Colors.lightGreen,
      ),
      body: Consumer<FoodProvider>(
        builder: (context, foodProvider, child) {
          if (foodProvider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          final foods = foodProvider.foods ?? []; // Null 체크

          if (foods.isEmpty) {
            return Center(child: Text('No food locations available.'));
          }

          final Set<Marker> markers = foods.map((food) {
            return Marker(
              markerId: MarkerId(food.id),
              position: LatLng(food.latitude, food.longitude),
              infoWindow: InfoWindow(
                title: food.name,
                snippet: food.description,
              ),
            );
          }).toSet();

          return GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(
                foods.isNotEmpty ? foods.first.latitude : 37.7749,
                foods.isNotEmpty ? foods.first.longitude : -122.4194,
              ),
              zoom: 12.0,
            ),
            markers: markers,
          );
        },
      ),
    );
  }
}
