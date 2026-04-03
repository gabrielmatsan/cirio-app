import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class LocationService {
  Future<LatLng?> getCurrentLocation({
    required void Function(String message) onError,
  }) async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    // verifica se o serviço de localizaçao esta ativado
    if (!serviceEnabled) {
      onError('Location service disabled. Please enable GPS.');
      return null;
    }

    var permission = await Geolocator.checkPermission();

    var permissionDenied = [
      LocationPermission.denied,
      LocationPermission.deniedForever,
    ];

    // verifica se a permissao de localizaçao foi negada
    if (permissionDenied.contains(permission)) {
      permission = await Geolocator.requestPermission();
      if (permissionDenied.contains(permission)) {
        onError('Location permission denied.');
        return null;
      }
    }

    // obtem a posicao atual do usuario
    final position = await Geolocator.getCurrentPosition();
    // retorna a posicao atual do usuario como LatLng
    return LatLng(position.latitude, position.longitude);
  }
}
