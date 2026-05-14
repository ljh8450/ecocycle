import 'package:location/location.dart';

class LocationService {
  final Location _location = Location();

  Future<LocationData?> getCurrentLocation() async {
    try {
      // 위치 서비스 활성화 확인
      final bool serviceEnabled = await _location.serviceEnabled();
      if (!serviceEnabled) {
        final bool serviceRequested = await _location.requestService();
        if (!serviceRequested) {
          print('Location service not enabled');
          return null;
        }
      }

      // 위치 권한 확인
      final PermissionStatus permissionStatus = await _location.hasPermission();
      if (permissionStatus == PermissionStatus.denied) {
        final PermissionStatus permissionRequest =
            await _location.requestPermission();
        if (permissionRequest != PermissionStatus.granted) {
          print('Location permission denied');
          return null;
        }
      }

      // 현재 위치 가져오기
      return await _location.getLocation();
    } catch (e) {
      print('Error getting location: $e');
      return null;
    }
  }
}
