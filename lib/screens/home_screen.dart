import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'add_food_screen.dart';
import '../providers/food_provider.dart';
import 'food_detail_screen.dart';
import 'map_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Future.delayed로 데이터 요청
    Future.delayed(Duration.zero, () {
      Provider.of<FoodProvider>(context, listen: false).fetchFoods();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('EcoCycle'),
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
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => FoodDetailScreen(food: food),
                  ),
                );
              },
            );
          }).toSet();

          return Column(
            children: [
              Expanded(
                flex: 2,
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: LatLng(
                      foods.isNotEmpty ? foods.first.latitude : 37.7749,
                      foods.isNotEmpty ? foods.first.longitude : -122.4194,
                    ),
                    zoom: 14.0,
                  ),
                  markers: markers,
                ),
              ),
              Expanded(
                flex: 3,
                child: ListView.builder(
                  itemCount: foods.length,
                  itemBuilder: (context, index) {
                    final food = foods[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
                        title: Column(
                          children: [
                            Text(food.name, textAlign: TextAlign.center),
                            Text(food.description, textAlign: TextAlign.center),
                          ],
                        ),
                        trailing: SizedBox(
                          width: 60,
                          child: Text(
                            '${food.price}원',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  FoodDetailScreen(food: food),
                            ),
                          );
                        },
                        tileColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              Provider.of<FoodProvider>(context, listen: false).fetchFoods();
            },
            tooltip: 'Refresh',
            child: Icon(Icons.refresh),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => AddFoodScreen()),
              );
            },
            tooltip: 'Add Food',
            child: Icon(Icons.add),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => MapScreen()),
              );
            },
            tooltip: 'Show Map',
            child: Icon(Icons.map),
          ),
        ],
      ),
    );
  }
}
